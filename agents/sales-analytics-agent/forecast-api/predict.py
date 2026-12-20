"""
DEPLOYMENT MODULE — load the trained Ensemble model and produce a volume
forecast. Designed to be imported and called by any other system (a script,
a web service, or an agent's tool-calling layer).

Usage:
    from predict import forecast_volume

    result = forecast_volume(months_ahead=3, future_price=None)
    # result = [{"month": "Aug-2026", "predicted_volume": 2790000.0}, ...]

If future_price is None, price is assumed flat at the last known value.
Pass a single number to assume that price for all forecast months, or a
list of length `months_ahead` to specify a different price per month.

Requires (in the same folder, produced by train_and_save_models.py):
    model_v1.json, model_v2.json, model_metadata.json, monthly_history.csv
"""
import pandas as pd
import numpy as np
import xgboost as xgb
import json
import os

_DIR = os.path.dirname(os.path.abspath(__file__))


def _load_artifacts():
    with open(os.path.join(_DIR, 'model_metadata.json')) as f:
        meta = json.load(f)

    model_v1 = xgb.XGBRegressor()
    model_v1.load_model(os.path.join(_DIR, 'model_v1.json'))

    model_v2 = xgb.XGBRegressor()
    model_v2.load_model(os.path.join(_DIR, 'model_v2.json'))

    history = pd.read_csv(os.path.join(_DIR, 'monthly_history.csv'), parse_dates=['date'])
    return meta, model_v1, model_v2, history


def _build_future_row(hist, next_date, future_price, features_needed):
    month_num = next_date.month
    row = {
        'time_index': hist['time_index'].iloc[-1] + 1,
        'month_sin': np.sin(2*np.pi*month_num/12),
        'month_cos': np.cos(2*np.pi*month_num/12),
        'log_price': np.log1p(future_price),
        'log_price_lag1': np.log1p(hist['price'].iloc[-1]),
        'log_price_lag2': np.log1p(hist['price'].iloc[-2]),
        'log_price_lag3': np.log1p(hist['price'].iloc[-3]),
        'log_orders_lag1': np.log1p(hist['orders'].iloc[-1]),
        'log_orders_lag2': np.log1p(hist['orders'].iloc[-2]),
        'log_orders_lag3': np.log1p(hist['orders'].iloc[-3]),
        'log_customers_lag1': np.log1p(hist['customers'].iloc[-1]),
        'log_customers_lag2': np.log1p(hist['customers'].iloc[-2]),
        'log_customers_lag3': np.log1p(hist['customers'].iloc[-3]),
        'volume_lag1': hist['volume'].iloc[-1],
        'volume_lag2': hist['volume'].iloc[-2],
        'volume_lag3': hist['volume'].iloc[-3],
        'volume_lag12': hist['volume'].iloc[-12],
        'volume_roll3': hist['volume'].iloc[-3:].mean(),
        'volume_roll6': hist['volume'].iloc[-6:].mean(),
        'volume_roll12': hist['volume'].iloc[-12:].mean(),
    }
    return pd.DataFrame([row])[features_needed]


def forecast_volume(months_ahead=3, future_price=None):
    """
    Returns a list of {"month": "Mon-YYYY", "predicted_volume": float} dicts,
    one per forecast month, using the Ensemble (average of model_v1 + model_v2).
    """
    meta, model_v1, model_v2, history = _load_artifacts()

    last_price = history['price'].iloc[-1]
    if future_price is None:
        price_path = [last_price] * months_ahead
    elif isinstance(future_price, (int, float)):
        price_path = [future_price] * months_ahead
    else:
        assert len(future_price) == months_ahead, "future_price list must match months_ahead"
        price_path = list(future_price)

    hist1, hist2 = history.copy(), history.copy()
    results = []

    for step in range(months_ahead):
        next_date = hist1['date'].iloc[-1] + pd.DateOffset(months=1)
        fp = price_path[step]

        X1 = _build_future_row(hist1, next_date, fp, meta['features_v1'])
        X2 = _build_future_row(hist2, next_date, fp, meta['features_v2'])

        pred1 = np.expm1(model_v1.predict(X1)[0])
        pred2 = np.expm1(model_v2.predict(X2)[0])
        pred_ensemble = (pred1 + pred2) / 2

        results.append({
            'month': next_date.strftime('%b-%Y'),
            'predicted_volume': round(float(pred_ensemble), 1),
            'model_v1_predicted_volume': round(float(pred1), 1),
            'model_v2_predicted_volume': round(float(pred2), 1),
            'price_assumption_usd': fp,
        })

        for hist, pred in [(hist1, pred1), (hist2, pred2)]:
            new_row = hist.iloc[-1:].copy()
            new_row['date'] = next_date
            new_row['volume'] = pred
            new_row['price'] = fp
            new_row['time_index'] = hist['time_index'].iloc[-1] + 1
            hist.loc[hist.index[-1] + 1] = new_row.iloc[0]

    return results


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description='Forecast dispatch volume (meters)')
    parser.add_argument('--months', type=int, default=3, help='How many months ahead to forecast')
    parser.add_argument('--price', type=float, default=None, help='Assumed flat price (USD) for all forecast months; omit to use last known price')
    args = parser.parse_args()

    forecast = forecast_volume(months_ahead=args.months, future_price=args.price)
    for row in forecast:
        print(f"{row['month']}: {row['predicted_volume']:,.0f} meters  "
              f"(v1={row['model_v1_predicted_volume']:,.0f}, v2={row['model_v2_predicted_volume']:,.0f}, "
              f"price assumption=${row['price_assumption_usd']:.4f})")
