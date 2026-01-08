import psycopg2
import os
from dotenv import load_dotenv

# Load environment variables
load_dotenv("Hospital project.env")
DB_PASSWORD = os.getenv("DB_PASSWORD")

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
    
    cursor.close()
    conn.close()
    
    # Connect to hospital_db
    conn = psycopg2.connect(
        host="localhost",
        database="hospital_db",
        user="postgres",
        password=DB_PASSWORD
    )
    conn.autocommit = False
    cursor = conn.cursor()
    
    # Read SQL file and execute statements
    # Use a cleaned SQL file that contains only CREATE TABLE and INSERT statements
    with open("init_tables.sql", "r") as f:
        sql_content = f.read()
    
    # Split and execute CREATE TABLE statements only
    lines = sql_content.split('\n')
    current_statement = ""
    
    for line in lines:
        if line.strip().startswith('--') or line.strip() == '':
            continue
        if line.strip().upper().startswith('CREATE DATABASE'):
            continue
        
        current_statement += " " + line
        
        if line.strip().endswith(';'):
            stmt = current_statement.replace('\n', ' ').strip()
            if stmt and not stmt.upper().startswith('CREATE DATABASE'):
                try:
                    cursor.execute(stmt)
                    print(f"✓ Executed: {stmt[:50]}...")
                except Exception as e:
                    print(f"⚠ {str(e)[:100]}")
            current_statement = ""
    
    conn.commit()
    cursor.close()
    conn.close()
    print("\n✓ Database setup completed successfully!")
    
except Exception as e:
    print(f"Error: {e}")
