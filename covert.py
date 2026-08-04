import pandas as pd
import sqlite3

db_path = "/Users/piyumiwijesirigunawardana/PYTHON projects/5/stroke_mortality.db"

conn = sqlite3.connect(db_path)

df = pd.read_csv("/Users/piyumiwijesirigunawardana/PYTHON projects/5/5.csv")
df.to_sql("stroke_data", conn, index=False, if_exists="replace")

conn.close()
