# Volume Forecast Model — Deployment Package

> **Note:** this public copy runs on **fake sample data**. The real sales history and the models trained on it are not included.
> To try it: `python make_sample_data.py` → `python train_and_save_models.py` → `python predict.py --months 3` (or `uvicorn app:app`).
> The model files and `monthly_history.csv` in this folder were trained on the fake data. The accuracy figures below are from the real data.

Final model: **Ensemble** of two XGBoost models (average of their predictions).
This was chosen as the balanced option — good average accuracy across many
historical time windows (rolling-CV MAPE 6.96%) while also tracking the most
recent months well (2.89% on the latest 6-month holdout).

| Model | What it is | Rolling-CV MAPE |
|---|---|---|
| model_v1 | Simple: price/orders/customers lag-1 only, default XGBoost params | 7.57% |
| model_v2 | Extended: lag-1/2/3 for price/orders/customers, hyperparameter-tuned | 6.82% |
| **Ensemble (deployed)** | Average of model_v1 + model_v2 predictions | **6.96%** |

## Files in this package

- `model_v1.json`, `model_v2.json` — the two trained XGBoost models (native XGBoost format).
- `model_metadata.json` — feature lists, hyperparameters, and training-cutoff date. `predict.py` reads this automatically.
- `monthly_history.csv` — the processed monthly dataset (aggregated + feature-engineered) as of the last training run. `predict.py` needs the most recent ~12 months of this to build lag/rolling features for the forecast.
- `train_and_save_models.py` — re-run this against a fresh data export to retrain and refresh all the files above.
- `predict.py` — the deployment module. Import it or run it from the command line.
- `data_source.py` — live-DB / Excel-fallback data loading (see the "live data" section below).
- `app.py` — FastAPI wrapper exposing `predict.py` as an HTTP endpoint.
- `Dockerfile` — containerized deployment.
- `volume-forecast-api.service` — systemd unit file for running without Docker.
- `retrain_cron.sh` — wrapper script for the scheduled retraining cron job.
- `track_accuracy.py` — drift monitoring (see that section below).

## How to use it

**As a Python function (for integration into your own code, an agent, or a service):**

```python
from predict import forecast_volume

# Forecast the next 3 months, assuming price stays at the last known level
result = forecast_volume(months_ahead=3)

# Or specify a price assumption (flat, or one value per month)
result = forecast_volume(months_ahead=3, future_price=3.00)
result = forecast_volume(months_ahead=6, future_price=[2.90, 2.95, 3.00, 3.00, 3.05, 3.05])
```

Returns a list of dicts:
```json
[
  {"month": "Dec-2026", "predicted_volume": 2789764.5,
   "model_v1_predicted_volume": 2797303.2, "model_v2_predicted_volume": 2782226.0,
   "price_assumption_usd": 3.0079}
]
```

**From the command line:**
```bash
python predict.py --months 3                 # flat price (last known)
python predict.py --months 3 --price 3.00     # assume price = 3.00 for all forecast months
```

## Integrating with an agent / other system

`forecast_volume()` is a plain Python function with simple inputs (an int and
an optional number/list) and a JSON-serializable output — it drops straight
into most agent tool-calling frameworks as a "tool":

- **Function-calling / tool-use agents** (OpenAI functions, LangChain tools, etc.): register `forecast_volume(months_ahead: int, future_price: float | list[float] | None)` as a tool. The docstring in `predict.py` doubles as the tool description.
- **REST API**: `app.py` already wraps `forecast_volume()` in a FastAPI route — see the deployment section below for how to run it on a server. Tested locally:
  ```bash
  curl "http://localhost:8000/forecast?months=3"
  curl "http://localhost:8000/forecast?months=3&price=3.3"
  ```
- **Scheduled job**: since this is a monthly-cadence model, a simple cron/scheduled task that calls `predict.py` once a month (right after month-end close) is usually all the "deployment" it needs — no low-latency serving required for the training side.

## Deploying to a server

Two request/response speeds are involved here, and they're handled separately:

- **Training is slow (minutes) but rare (monthly)** — it runs in the background as a scheduled job. No one waits on it.
- **Prediction is fast (~50-60ms measured) and happens on every user/agent query** — it just loads the already-trained files from disk and does a few `.predict()` calls. No retraining, no database hit, per query.

So "deploying" really means two things running independently on the server: an always-on API process (fast lane), and a monthly cron job (slow lane).

### Option A — Docker (recommended, most portable)

```bash
docker build -t volume-forecast-api .
docker run -d -p 8000:8000 \
  -e DB_HOST=your-db-host -e DB_SERVICE=your-service -e DB_USER=... -e DB_PASSWORD=... \
  --name volume-forecast volume-forecast-api
```
That starts the API (fast lane). For the slow lane (retraining), run the same image on a schedule instead of as a standing service, e.g. via your platform's job scheduler (Kubernetes CronJob, cloud scheduled task, etc.) with the command overridden to `python train_and_save_models.py`.

### Option B — Directly on a Linux server (no Docker)

1. Copy this whole `deployment_package` folder to the server, e.g. `/opt/volume-forecast/deployment_package`.
2. Create a virtualenv and install dependencies:
   ```bash
   python3 -m venv /opt/volume-forecast/venv
   /opt/volume-forecast/venv/bin/pip install -r requirements.txt fastapi uvicorn
   ```
3. **Fast lane** — install `volume-forecast-api.service` as a systemd service (edit the paths/credentials in the file first):
   ```bash
   sudo cp volume-forecast-api.service /etc/systemd/system/
   sudo systemctl daemon-reload
   sudo systemctl enable --now volume-forecast-api
   ```
   This keeps the API running and auto-restarts it if it crashes or the server reboots.
4. **Slow lane** — install `retrain_cron.sh` as a monthly cron job (edit the credentials in the script first):
   ```bash
   chmod +x retrain_cron.sh
   crontab -e
   # add: run 2am on the 2nd of every month
   0 2 2 * * /opt/volume-forecast/deployment_package/retrain_cron.sh >> /opt/volume-forecast/retrain.log 2>&1
   ```
5. **No restart needed after retraining** — `predict.py` reads `model_v1.json`, `model_v2.json`, and `monthly_history.csv` fresh from disk on every call, so the already-running API picks up newly retrained files automatically on its very next request.

### Security notes
- Never hardcode DB credentials in the scripts — both the systemd file and the cron script have placeholder values you must fill in with your actual server's secrets (or better, load them from your server's secrets manager).
- If this API is reachable from outside your internal network, put it behind a reverse proxy (nginx) with HTTPS and, at minimum, an API key check — `app.py` as given has no auth, it assumes a trusted internal caller (e.g. an internal agent).

## Going from a manual Excel export to live data

The Excel file this project was built on has a second tab ("Sheet6") that
reveals its own origin:

```
select * from sales_dispatch_mv@prod
```

That's an Oracle query against a materialized view, run manually and
exported to Excel each time. `data_source.py` is the fix: it runs that same
query directly from Python instead of a human doing it by hand.

- `load_raw_data(source='auto', excel_path=...)` tries a live DB connection
  first (reads `DB_HOST`, `DB_PORT`, `DB_SERVICE`, `DB_USER`, `DB_PASSWORD`
  from the environment — never hardcode credentials in the script) and
  **falls back to the Excel file** if the DB isn't reachable or configured.
  This is why the exact same code works unchanged on your laptop (no DB
  access → uses Excel) and on a server (DB configured → uses live data).
- `train_and_save_models.py` already calls this — you don't need to touch
  the rest of the pipeline when you switch from file to live DB.
- Set `source='db'` once you're ready to require the live connection (e.g.
  in production, so a silent fallback to a stale Excel file never happens
  unnoticed).
- The query re-reads full history every run, which is fine at the current table size but
  will slow down as the table grows. `data_source.py` has a commented
  example of switching to an incremental pull (`WHERE trx_date > last_date`)
  once that matters.

**What "live" means for this model in practice:** the model forecasts at
*monthly* granularity, so there's no benefit to querying it every minute —
what actually matters is that each *retraining* run pulls the latest
committed data instead of a manually refreshed export. A monthly (or
quarterly) scheduled job that calls `train_and_save_models.py` against the
live DB is the right cadence; `predict.py` itself stays fast and can be
called as often as needed, it just reads the already-processed
`monthly_history.csv` rather than hitting the database each time.

## Monitoring drift over time

`track_accuracy.py` logs actual-vs-predicted once a forecasted month's real
number is known, and warns if recent months are trending worse than a set
threshold:

```bash
python track_accuracy.py --month "Jul-2026" --predicted 2800000 --actual 2850000
```

This builds `accuracy_log.csv` over time — check it (or its drift warning)
before assuming the model is still performing as well as it did when it was
first built. This is what tells you the model needs attention, instead of
trusting it blindly forever.

## Retraining — important

This model was trained on data through **Jul-2026**. Its accuracy will drift
as real business patterns evolve, so:

1. **Retrain monthly** (or at minimum quarterly): re-run `train_and_save_models.py`
   pointed at your latest data export. This regenerates all model files and
   `monthly_history.csv` so `predict.py` always forecasts from the most recent
   actuals.
2. Feed it the **same raw export format** used throughout this project
   (`sample_dispatch_data.xlsx`, sheet `dataset 2`, same column names). If
   your source schema changes, update the column references inside
   `build_monthly_features()` in `train_and_save_models.py` to match.
3. **Future price is always an assumption**, not a fact — the model cannot
   know next month's price. Pass your team's actual planned price via the
   `future_price` argument whenever you have one; only fall back to "flat at
   last known price" when you don't.

## Known limitations (be upfront about these with stakeholders)

- Rolling-CV MAPE is ~7% — expect individual months to be off by roughly that
  much on average; some months (driven by lumpy real-world order timing) can
  be off by considerably more (worst observed fold: ~13%).
- The model forecasts **total monthly volume**, not by customer/segment/brand
  — testing showed splitting by category made accuracy worse with this much
  history, not better (see project notes).
- It has no visibility into orders not yet in the system. If you have an
  actual order-backlog/pipeline figure for the forecast months, that is more
  reliable than this model's guess and should be used instead or blended in.
