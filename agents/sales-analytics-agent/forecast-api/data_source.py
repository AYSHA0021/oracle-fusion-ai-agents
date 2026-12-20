"""
DATA SOURCE ABSTRACTION — this is the piece that lets the model stop depending
on a manually-exported Excel file and instead read directly from your live
database, going forward.

Why this matters: the Excel file we've been using has a second tab
("Sheet6") that reveals exactly where this data actually comes from:

    select * from sales_dispatch_mv@prod

That's an Oracle query against a materialized view called
SALES_DISPATCH_MV, via a database link named "prod". In other words,
someone was manually running that query and exporting the result to Excel
each time. The live-data fix is simple in concept: run that SAME query
directly from Python, on a schedule, instead of a human doing it manually.

This module gives you ONE function, `load_raw_data()`, that the rest of the
pipeline (train_and_save_models.py) calls. Everything downstream (feature
engineering, model training, prediction) stays IDENTICAL whether the data
came from a live DB query or a fallback Excel file — that's the point of
this abstraction layer.
"""
import os
import pandas as pd

# The exact query this system was built on. Adjust the WHERE clause if you
# want incremental pulls (see note at the bottom of this file).
SQL_QUERY = "SELECT * FROM sales_dispatch_mv"
# If this code runs OUTSIDE the "prod" database itself, keep the dblink:
SQL_QUERY_VIA_DBLINK = "SELECT * FROM sales_dispatch_mv@prod"


def _get_db_connection():
    """
    Builds a live DB connection from environment variables. Nothing is
    hardcoded here on purpose -- credentials belong in your environment /
    secrets manager, never in source code.

    Required env vars (set these wherever this code actually runs -- a
    server, a scheduled job, a container, etc.):
        DB_HOST, DB_PORT, DB_SERVICE, DB_USER, DB_PASSWORD

    Uses the modern 'oracledb' driver (pure Python, no Oracle Instant Client
    install needed in "thin" mode). Install with: pip install oracledb sqlalchemy
    """
    import oracledb
    from sqlalchemy import create_engine

    host = os.environ['DB_HOST']
    port = os.environ.get('DB_PORT', '1521')
    service = os.environ['DB_SERVICE']
    user = os.environ['DB_USER']
    password = os.environ['DB_PASSWORD']

    dsn = oracledb.makedsn(host, port, service_name=service)
    engine = create_engine(
        "oracle+oracledb://",
        creator=lambda: oracledb.connect(user=user, password=password, dsn=dsn)
    )
    return engine


def load_raw_data(source='auto', excel_path=None, use_dblink=False, where_clause=None):
    """
    Returns the raw transaction-level dataframe, with the SAME columns/shape
    as the Excel export this project was built on (sheet 'dataset 2').

    source:
        'auto'  -> try the live DB first (if DB_HOST etc. are set in the
                   environment); fall back to excel_path if the DB isn't
                   reachable or configured. This is the recommended default
                   once you deploy -- it lets the same code run safely on a
                   laptop (falls back to file) and on a server (uses live DB).
        'db'    -> force a live DB query; raises if not configured/reachable.
        'excel' -> force reading from excel_path (useful for local testing).

    where_clause: optional SQL filter, e.g. "WHERE trx_date >= DATE '2024-01-01'"
        for an incremental pull instead of the full history every time.
    """
    query = SQL_QUERY_VIA_DBLINK if use_dblink else SQL_QUERY
    if where_clause:
        query = f"{query} {where_clause}"

    def _try_db():
        engine = _get_db_connection()
        df = pd.read_sql(query, engine)
        df.columns = [c.strip('"').lower() if isinstance(c, str) else c for c in df.columns]
        return df

    if source == 'db':
        return _try_db()

    if source == 'excel':
        if excel_path is None:
            raise ValueError("excel_path is required when source='excel'")
        df = pd.read_excel(excel_path, sheet_name='dataset 2')
        df.columns = [c.strip('"') for c in df.columns]
        return df

    # source == 'auto'
    required_env = ['DB_HOST', 'DB_SERVICE', 'DB_USER', 'DB_PASSWORD']
    if all(os.environ.get(v) for v in required_env):
        try:
            return _try_db()
        except Exception as e:
            print(f"[data_source] Live DB configured but unreachable ({e}); falling back to Excel.")
    if excel_path is None:
        raise RuntimeError(
            "No live DB configured (missing env vars) and no excel_path fallback given. "
            "Either set DB_HOST/DB_SERVICE/DB_USER/DB_PASSWORD, or pass excel_path=..."
        )
    df = pd.read_excel(excel_path, sheet_name='dataset 2')
    df.columns = [c.strip('"') for c in df.columns]
    return df


# ---------------------------------------------------------------------------
# INCREMENTAL PULL NOTE:
# The full query re-reads the entire history every time, which is fine while
# the table is this size (~135k rows) but will get slower as it grows. Once
# that matters, switch to an incremental pull + append pattern, e.g.:
#
#   last_date = pd.read_csv('monthly_history.csv')['date'].max()
#   where = f"WHERE trx_date > DATE '{last_date}'"
#   new_rows = load_raw_data(source='db', where_clause=where)
#   # append new_rows to your stored raw history, then re-run the monthly
#   # aggregation over the combined set (aggregation itself is cheap; it's
#   # only the DB scan you're saving time on).
# ---------------------------------------------------------------------------
