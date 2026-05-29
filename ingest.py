import pandas as pd
from sqlalchemy import create_engine

URL = "postgresql://admin:password@localhost:5432/taxidb"
engine = create_engine(URL)

print("Downloading NYC taxi data...")
df = pd.read_parquet(
    "https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2024-01.parquet"
)

print(f"Loaded {len(df):,} rows. Columns: {list(df.columns)}")

print("Writing to Postgres...")
df.to_sql("raw_trips", engine, if_exists="replace",
          index=False, chunksize=10000)

print("Done! Table raw_trips created in taxidb.")