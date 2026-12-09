import os
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

load_dotenv()
engine = create_engine(
    f"postgresql+psycopg2://postgres:{os.environ['PG_PASSWORD']}@localhost:5432/olist"
)

#__file__ è il percorso di questo script, cioè src/load_to_postgres.py;
#.resolve() lo trasforma in percorso completo, per esempio C:\Users\tu\Progetti\olist-sales-analytics\src\load_to_postgres.py;
#.parents[1] risale di due livelli: parents[0] è la cartella src, parents[1] è la cartella principale del progetto;
#/ "data" aggiunge la sottocartella data.
DATA_DIR = Path(__file__).resolve().parents[1] / "data"
print(DATA_DIR)

with engine.begin() as conn:
    conn.execute(text("CREATE SCHEMA IF NOT EXISTS raw"))

for csv_file in sorted(DATA_DIR.glob("*.csv")):
    # olist_orders_dataset.csv -> orders
    table = csv_file.stem.replace("olist_", "").replace("_dataset", "")
    df = pd.read_csv(csv_file)
    df.to_sql(table, engine, schema="raw", if_exists="replace", index=False, chunksize=10_000)
    print(f"{table}: {len(df):,} righe caricate")