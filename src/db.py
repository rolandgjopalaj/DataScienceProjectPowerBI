import os

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine

load_dotenv()

def get_engine():
    return create_engine(
        f"postgresql+psycopg2://postgres:{os.environ['PG_PASSWORD']}@localhost:5432/olist"
    )

def query(sql: str) -> pd.DataFrame:
    """Esegue una query e restituisce un DataFrame."""
    return pd.read_sql(sql, get_engine())

orders = query("SELECT * FROM dw.fact_order_items LIMIT 5")
print(orders)