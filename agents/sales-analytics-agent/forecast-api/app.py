"""
REST API wrapper around predict.py, for deploying on a server so any system
(an agent, another app, a dashboard) can call it over HTTP instead of
importing Python code directly.

Run locally to test:
    pip install fastapi uvicorn
    uvicorn app:app --host 0.0.0.0 --port 8000

Then call it:
    curl "http://localhost:8000/forecast?months=3"
    curl "http://localhost:8000/forecast?months=3&price=3.3"
    curl "http://localhost:8000/health"
"""
from fastapi import FastAPI, HTTPException
from predict import forecast_volume

app = FastAPI(title="Volume Forecast API", version="1.0")


@app.get("/health")
def health():
    """Simple liveness check -- use this for your server's health monitoring."""
    return {"status": "ok"}


@app.get("/forecast")
def get_forecast(months: int = 3, price: float = None):
    """
    months: how many months ahead to forecast (default 3)
    price: optional flat price assumption (USD) for all forecast months;
           omit to assume price stays at the last known level.
    """
    if months < 1 or months > 12:
        raise HTTPException(status_code=400, detail="months must be between 1 and 12")
    try:
        result = forecast_volume(months_ahead=months, future_price=price)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    return {"forecast": result}
