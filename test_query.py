from dotenv import load_dotenv
import os
import pandas as pd
import psycopg2

load_dotenv("Hospital project.env")
DB_PASSWORD = os.getenv("DB_PASSWORD")
conn = psycopg2.connect(host="localhost", database="hospital_db", user="postgres", password=DB_PASSWORD)
df = pd.read_sql("SELECT * FROM patients", conn)
print(df)
conn.close()
