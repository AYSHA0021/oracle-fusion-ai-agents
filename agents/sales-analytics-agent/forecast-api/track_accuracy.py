"""
DRIFT MONITORING — once a forecasted month's actual number is finally known
(after month-end close), log how far off the prediction was. Run this once a
month, right after you retrain, to build a running accuracy log over time.

This is what tells you WHEN the model needs attention (e.g. errors trending
up for 2-3 months in a row) instead of just trusting it blindly forever.

Usage:
    python track_accuracy.py --month "Jul-2026" --predicted 2800000 --actual 2850000
"""
import argparse
import csv
import os
from datetime import datetime

LOG_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'accuracy_log.csv')


def log_result(month, predicted, actual, logged_at=None):
    error = predicted - actual
    error_pct = (error / actual * 100) if actual else None
    row = {
        'month': month,
        'predicted_volume': predicted,
        'actual_volume': actual,
        'error': error,
        'error_pct': round(error_pct, 2) if error_pct is not None else None,
        'logged_at': logged_at or datetime.utcnow().isoformat(timespec='seconds'),
    }

    file_exists = os.path.exists(LOG_PATH)
    with open(LOG_PATH, 'a', newline='') as f:
        writer = csv.DictWriter(f, fieldnames=list(row.keys()))
        if not file_exists:
            writer.writeheader()
        writer.writerow(row)
    return row


def check_drift(threshold_pct=10, lookback=3):
    """Warn if the last `lookback` logged months averaged worse than
    `threshold_pct` MAPE -- a simple, practical drift signal."""
    if not os.path.exists(LOG_PATH):
        print("No accuracy log yet.")
        return
    import pandas as pd
    log = pd.read_csv(LOG_PATH)
    recent = log.tail(lookback)
    if len(recent) < lookback:
        print(f"Only {len(recent)} logged months so far -- need {lookback} to check drift.")
        return
    avg_abs_err = recent['error_pct'].abs().mean()
    if avg_abs_err > threshold_pct:
        print(f"⚠️  DRIFT WARNING: last {lookback} months averaged {avg_abs_err:.1f}% error "
              f"(threshold {threshold_pct}%). Consider retraining / reviewing features.")
    else:
        print(f"OK: last {lookback} months averaged {avg_abs_err:.1f}% error (within {threshold_pct}% threshold).")


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='Log actual vs predicted volume for drift monitoring')
    parser.add_argument('--month', required=True, help='e.g. "Jul-2026"')
    parser.add_argument('--predicted', type=float, required=True)
    parser.add_argument('--actual', type=float, required=True)
    parser.add_argument('--threshold', type=float, default=10, help='Drift warning threshold, %% MAPE')
    args = parser.parse_args()

    row = log_result(args.month, args.predicted, args.actual)
    print(f"Logged: {row}")
    check_drift(threshold_pct=args.threshold)
