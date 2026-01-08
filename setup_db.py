import psycopg2
from psycopg2 import sql
import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv("Hospital project.env")
DB_PASSWORD = os.getenv("DB_PASSWORD")

# Connect to default postgres database
try:
    conn = psycopg2.connect(
        host="localhost",
        database="postgres",
        user="postgres",
        password=DB_PASSWORD
    )
    conn.autocommit = True
    cursor = conn.cursor()
    
    # Create database
    try:
        cursor.execute("CREATE DATABASE hospital_db")
        print("✓ Database created successfully")
    except psycopg2.Error as e:
        if "already exists" in str(e):
            print("✓ Database already exists")
        else:
            raise
    
    cursor.close()
    conn.close()
    
    # Now connect to the new database and create tables
    conn = psycopg2.connect(
        host="localhost",
        database="hospital_db",
        user="postgres",
        password=DB_PASSWORD
    )
    cursor = conn.cursor()
    
    # Read and execute SQL file
    with open("Hosptal Analysis.SQL2.sql", "r") as f:
        sql_content = f.read()
        # Split by semicolon and execute each statement
        statements = sql_content.split(";")
        for statement in statements:
            if statement.strip():
                try:
                    cursor.execute(statement)
                except psycopg2.Error as e:
                    if "already exists" not in str(e):
                        print(f"Skipping: {e}")
    
    conn.commit()
    cursor.close()
    conn.close()
    print("✓ Database setup completed successfully!")
    
except Exception as e:
    print(f"Error: {e}")
