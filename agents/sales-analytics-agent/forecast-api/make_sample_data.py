"""
Creates a FAKE transaction-level dataset with the same columns as the real
dispatch export, so the training and forecast code can be run publicly.
The real company data is not included in this repository.

    python make_sample_data.py      # writes sample_dispatch_data.xlsx
    python train_and_save_models.py # trains both models on the fake data
"""
import numpy as np
import pandas as pd

rng = np.random.default_rng(42)
months = pd.period_range("2016-01", pd.Timestamp.today().to_period("M"), freq="M")
customers = [f"CUSTOMER_{i:03d}" for i in range(1, 121)]

rows = []
order_no = 100000
for t, ym in enumerate(months):
    season = 1 + 0.15 * np.sin(2 * np.pi * (ym.month - 3) / 12)
    trend = 1 + 0.01 * t
    n_orders = int(rng.normal(150, 15) * season)
    price = 2.5 + 0.004 * t + rng.normal(0, 0.05)
    for _ in range(max(n_orders, 20)):
        order_no += 1
        day = int(rng.integers(1, ym.days_in_month + 1))
        rows.append({
            "trx_date": pd.Timestamp(ym.year, ym.month, day),
            "sales order#": order_no,
            "customer": rng.choice(customers),
            "volume (meters)": float(rng.gamma(4, 2500) * trend * season),
            "price (usd)": round(float(price * rng.normal(1, 0.06)), 2),
        })

df = pd.DataFrame(rows)
df.to_excel("sample_dispatch_data.xlsx", sheet_name="dataset 2", index=False)
print(f"Wrote sample_dispatch_data.xlsx with {len(df):,} fake rows")
