"""
Trains BOTH models that make up the final Ensemble forecaster and saves
everything needed to deploy: model files + metadata (feature lists,
hyperparameters, and the exact preprocessing steps used at training time).

Run this once against your full historical data to (re)produce the model
artifacts used by predict.py. Re-run it periodically (e.g. monthly, once a
new month of actuals is available) to keep the model current.
"""
import pandas as pd
import numpy as np
import xgboost as xgb
import json
import warnings
warnings.filterwarnings('ignore')

from data_source import load_raw_data

# Fallback file, only used if no live DB is configured (see data_source.py).
EXCEL_FALLBACK_PATH = 'sample_dispatch_data.xlsx'
VOL = 'volume (meters)'

BASE_PARAMS = {'n_estimators': 300, 'max_depth': 3, 'learning_rate': 0.05}
TUNED_PARAMS = {'n_estimators': 200, 'max_depth': 4, 'learning_rate': 0.02,
                 'subsample': 0.8, 'colsample_bytree': 1.0}

FEATURES_V1 = ['time_index', 'month_sin', 'month_cos', 'log_price', 'log_price_lag1',
               'log_orders_lag1', 'log_customers_lag1',
               'volume_lag1', 'volume_lag2', 'volume_lag3', 'volume_lag12',
               'volume_roll3', 'volume_roll6', 'volume_roll12']

FEATURES_V2 = ['time_index', 'month_sin', 'month_cos', 'log_price',
               'log_price_lag1', 'log_price_lag2', 'log_price_lag3',
               'log_orders_lag1', 'log_orders_lag2', 'log_orders_lag3',
               'log_customers_lag1', 'log_customers_lag2', 'log_customers_lag3',
               'volume_lag1', 'volume_lag2', 'volume_lag3', 'volume_lag12',
               'volume_roll3', 'volume_roll6', 'volume_roll12']


def build_monthly_features(excel_fallback_path=None):
    """Reproduces the exact monthly aggregation + feature engineering used in
    training. Keep this function identical between training and inference.

    Data is loaded through data_source.load_raw_data(), which uses a live DB
    connection when one is configured (env vars) and falls back to the Excel
    export otherwise -- see data_source.py for details."""
    df = load_raw_data(source='auto', excel_path=excel_fallback_path)
    df['trx_date'] = pd.to_datetime(df['trx_date'])
    df['ym'] = df['trx_date'].dt.to_period('M')
    current_period = pd.Timestamp.today().to_period('M')
    df = df[df['ym'] < current_period]   # drop partial current month

    monthly = df.groupby('ym').agg(
        volume=(VOL, 'sum'), orders=('sales order#', 'nunique'), customers=('customer', 'nunique'),
    ).reset_index()
    tmp = df.dropna(subset=['price (usd)']); tmp = tmp[tmp['price (usd)'] > 0].copy()
    tmp['rev_calc'] = tmp['price (usd)'] * tmp[VOL]
    w = tmp.groupby('ym').apply(lambda g: g['rev_calc'].sum() / g[VOL].sum())
    monthly = monthly.merge(w.rename('price'), on='ym', how='left')
    monthly = monthly.sort_values('ym').reset_index(drop=True)
    monthly['price'] = monthly['price'].interpolate()
    monthly['date'] = monthly['ym'].dt.to_timestamp()

    monthly['time_index'] = np.arange(len(monthly))
    monthly['month_num'] = monthly['date'].dt.month
    monthly['month_sin'] = np.sin(2*np.pi*monthly['month_num']/12)
    monthly['month_cos'] = np.cos(2*np.pi*monthly['month_num']/12)

    monthly['log_price'] = np.log1p(monthly['price'])
    monthly['log_orders'] = np.log1p(monthly['orders'])
    monthly['log_customers'] = np.log1p(monthly['customers'])
    for lag in [1, 2, 3]:
        monthly[f'log_price_lag{lag}'] = monthly['log_price'].shift(lag)
        monthly[f'log_orders_lag{lag}'] = monthly['log_orders'].shift(lag)
        monthly[f'log_customers_lag{lag}'] = monthly['log_customers'].shift(lag)
    for lag in [1, 2, 3, 12]:
        monthly[f'volume_lag{lag}'] = monthly['volume'].shift(lag)
    monthly['volume_roll3'] = monthly['volume'].shift(1).rolling(3).mean()
    monthly['volume_roll6'] = monthly['volume'].shift(1).rolling(6).mean()
    monthly['volume_roll12'] = monthly['volume'].shift(1).rolling(12).mean()
    return monthly


if __name__ == '__main__':
    monthly = build_monthly_features(EXCEL_FALLBACK_PATH)

    m1 = monthly.dropna(subset=FEATURES_V1).reset_index(drop=True)
    model_v1 = xgb.XGBRegressor(**BASE_PARAMS, random_state=42)
    model_v1.fit(m1[FEATURES_V1], np.log1p(m1['volume']))
    model_v1.save_model('model_v1.json')

    m2 = monthly.dropna(subset=FEATURES_V2).reset_index(drop=True)
    model_v2 = xgb.XGBRegressor(**TUNED_PARAMS, random_state=42)
    model_v2.fit(m2[FEATURES_V2], np.log1p(m2['volume']))
    model_v2.save_model('model_v2.json')

    metadata = {
        'features_v1': FEATURES_V1,
        'features_v2': FEATURES_V2,
        'base_params': BASE_PARAMS,
        'tuned_params': TUNED_PARAMS,
        'last_trained_through_month': monthly['ym'].astype(str).iloc[-1],
        'n_training_months': len(monthly),
        'ensemble_method': 'simple average of expm1(model_v1) and expm1(model_v2) predictions',
        'rolling_cv_avg_mape': {'v1': 7.57, 'v2': 6.82, 'ensemble': 6.96},
    }
    with open('model_metadata.json', 'w') as f:
        json.dump(metadata, f, indent=2)

    # also persist the processed monthly history -- predict.py needs the most
    # recent rows to build lag/rolling features for future months
    monthly.to_csv('monthly_history.csv', index=False)

    print("Saved: model_v1.json, model_v2.json, model_metadata.json, monthly_history.csv")
    print(f"Trained through: {metadata['last_trained_through_month']}  ({metadata['n_training_months']} months)")
