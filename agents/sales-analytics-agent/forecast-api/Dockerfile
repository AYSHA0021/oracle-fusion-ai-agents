# Containerized deployment -- the most portable option across servers.
# Build:  docker build -t volume-forecast-api .
# Run:    docker run -d -p 8000:8000 \
#           -e DB_HOST=... -e DB_SERVICE=... -e DB_USER=... -e DB_PASSWORD=... \
#           --name volume-forecast volume-forecast-api

FROM python:3.11-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt fastapi uvicorn

COPY . .

EXPOSE 8000
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
