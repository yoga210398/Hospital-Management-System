import psycopg2
import os
from dotenv import load_dotenv

load_dotenv("Hospital project.env")
DB_PASSWORD = os.getenv("DB_PASSWORD")

try:
    conn = psycopg2.connect(host="localhost", database="hospital_db", user="postgres", password=DB_PASSWORD)
    cur = conn.cursor()
    cur.execute("SELECT tablename FROM pg_catalog.pg_tables WHERE schemaname='public';")
    tables = [r[0] for r in cur.fetchall()]
    print("Public tables:", tables)
    if 'patients' in tables:
        cur.execute('SELECT COUNT(*) FROM patients')
        print('patients row count:', cur.fetchone()[0])
    else:
        print('patients table NOT FOUND')
    cur.close()
    conn.close()
except Exception as e:
    print('Error:', e)
