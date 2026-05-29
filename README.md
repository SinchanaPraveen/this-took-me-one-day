# NYC Taxi Analytics Pipeline

An end-to-end data pipeline analyzing 3 million NYC taxi trips from January 2024.

## Tech Stack
- Python + Pandas — data ingestion
- PostgreSQL + Docker — data storage
- dbt — data transformation
- SQL — analytical queries

## Architecture
Raw Data → Python Ingestion → PostgreSQL (Bronze) → dbt Models (Silver/Gold) → SQL Analysis

## What I Built
- Ingested 2.9 million rows of real NYC taxi data into PostgreSQL
- Built dbt transformation models to clean and enrich the raw data
- Added calculated columns: trip duration in minutes, cost per mile
- Wrote analytical SQL queries to extract business insights

## Key Insights
- Airport pickups (JFK zone 132) generated $11.2M revenue at $80.88 avg fare
- Credit card trips tip 26% on average vs 0% recorded for cash (data quality issue)
- Trip duration peaks at 3-4 PM despite shorter distances due to traffic
- Sunday trip volume drops 20-30% below weekday averages consistently
- Found 4 dirty date records spanning 2002-2009 in a January 2024 dataset

## How to Run
1. Start Postgres: `docker start taxi-postgres`
2. Activate venv: `source venv/bin/activate`
3. Run ingestion: `python ingest.py`
4. Run dbt models: `/path/to/venv/bin/dbt run`
5. Query results in psql or Docker Desktop