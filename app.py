import streamlit as st
import psycopg2
import pandas as pd
import os
from dotenv import load_dotenv

# Load environment variables from .env (local development)
load_dotenv("Hospital project.env")

# Get DB credentials with priority: .env > streamlit.secrets > defaults
def get_db_config():
    # Try .env first
    host = os.getenv("DB_HOST", "").strip()
    database = os.getenv("DB_NAME", "").strip()
    user = os.getenv("DB_USER", "").strip()
    password = os.getenv("DB_PASSWORD", "").strip()
    port = os.getenv("DB_PORT", "5432").strip()
    
    # If .env vars are missing or empty, try streamlit.secrets (for Streamlit Cloud)
    if not host or not database or not user or not password:
        try:
            host = st.secrets.get("DB_HOST", "") or host
            database = st.secrets.get("DB_NAME", "") or database
            user = st.secrets.get("DB_USER", "") or user
            password = st.secrets.get("DB_PASSWORD", "") or password
            port = st.secrets.get("DB_PORT", "5432") or port
        except:
            pass
    
    # Apply safe defaults if still empty
    host = host or "localhost"
    database = database or "hospital_db"
    user = user or "postgres"
    port = port or "5432"
    
    return {
        "host": host,
        "database": database,
        "user": user,
        "password": password,
        "port": port
    }

db_config = get_db_config()

if not db_config["password"]:
    st.error("❌ Database password not configured")
    st.error("**Local Development:** Add DB_PASSWORD to 'Hospital project.env'")
    st.error("**Streamlit Cloud:** Set DB_PASSWORD in Settings → Secrets")
    st.stop()

# PostgreSQL connection with error handling
try:
    conn = psycopg2.connect(
        host=db_config["host"],
        database=db_config["database"],
        user=db_config["user"],
        password=db_config["password"],
        port=db_config["port"]
    )
except psycopg2.OperationalError as e:
    st.error(f"❌ Database connection failed")
    st.error(f"Host: {db_config['host']}")
    st.error(f"Error: {str(e)}")
    st.info("**Local Setup:** Ensure PostgreSQL is running (`psql -U postgres`)")
    st.info("**Streamlit Cloud:** Verify database credentials in Settings → Secrets")
    st.stop()

st.set_page_config(page_title="Hospital Management System", layout="wide")
st.title("🏥 Hospital Management System")

# Function to load data from database
def load_data(query):
    return pd.read_sql(query, conn)

# Sidebar menu
menu = st.sidebar.selectbox(
    "Menu",
    ["Patients", "Doctors", "Treatments", "Payments", "Reports"]
)

# ================== PAGES ==================

if menu == "Patients":
    st.subheader("Patients Details")
    df = load_data("SELECT * FROM patients")
    st.dataframe(df)

elif menu == "Doctors":
    st.subheader("Doctors Details")
    df = load_data("SELECT * FROM doctors")
    st.dataframe(df)

elif menu == "Treatments":
    st.subheader("Treatments Details")
    df = load_data("SELECT * FROM treatments")
    st.dataframe(df)

elif menu == "Payments":
    st.subheader("Payments Details")
    df = load_data("SELECT * FROM payments")
    st.dataframe(df)

elif menu == "Reports":
    st.subheader("Patient Treatment Report")

    report_query = """
    SELECT 
        p.patient_name,
        d.doctor_name,
        t.disease,
        t.cost
    FROM treatments t
    JOIN patients p ON t.patient_id = p.patient_id
    JOIN doctors d ON t.doctor_id = d.doctor_id
    """
    report_df = load_data(report_query)
    st.dataframe(report_df)

    st.subheader("Total Bill Per Patient")

    bill_query = """
    SELECT 
        p.patient_name,
        SUM(t.cost) AS total_bill
    FROM treatments t
    JOIN patients p ON t.patient_id = p.patient_id
    GROUP BY p.patient_name
    """
    bill_df = load_data(bill_query)
    st.dataframe(bill_df)
