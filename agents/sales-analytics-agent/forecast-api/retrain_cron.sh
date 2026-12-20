#!/bin/bash
# Wrapper script for the scheduled retraining job. Point cron at THIS script
# (not train_and_save_models.py directly) so environment/paths are set
# consistently no matter what shell cron uses.
#
# Install as a monthly cron job (edit paths/credentials first):
#   crontab -e
#   # Run at 2am on the 2nd of every month (gives time for month-end close):
#   0 2 2 * * /opt/volume-forecast/deployment_package/retrain_cron.sh >> /opt/volume-forecast/retrain.log 2>&1

set -e
cd "$(dirname "$0")"

export DB_HOST="your-db-host"
export DB_PORT="1521"
export DB_SERVICE="your-service-name"
export DB_USER="your-db-user"
export DB_PASSWORD="your-db-password"

# Activate your virtualenv if you're using one:
# source /opt/volume-forecast/venv/bin/activate

echo "=== Retrain started: $(date) ==="
python3 train_and_save_models.py
echo "=== Retrain finished: $(date) ==="

# NOTE: no service restart needed. predict.py / app.py read model_v1.json,
# model_v2.json, and monthly_history.csv fresh from disk on every call, so
# a running API server picks up the newly retrained files automatically on
# its very next request.
