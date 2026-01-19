import pandas as pd
import sqlite3

df = pd.read_csv("data/processed/demand_silver.csv")

conn = sqlite3.connect("data/sql/demand.db")
df.to_sql("sales", conn, if_exists="replace", index=False)

conn.close()