# Hospital Management System

A Streamlit-based hospital patient management dashboard.

## Local Setup

### Prerequisites
- PostgreSQL installed and running on `localhost:5432`
- Python 3.8+

### Installation

1. Clone or download this project
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

3. Configure `.env` file:
   ```
   DB_HOST=localhost
   DB_PORT=5432
   DB_NAME=hospital_db
   DB_USER=postgres
   DB_PASSWORD=your_password
   ```

4. Initialize the database:
   ```bash
   python setup_db_fixed.py
   ```

5. Run the app:
   ```bash
   streamlit run app.py
   ```

The app will open at `http://localhost:8501`

---

## Hosting on Streamlit Cloud

### Step 1: Push to GitHub
- Create a GitHub repository and push this project

### Step 2: Deploy to Streamlit Cloud
1. Go to [streamlit.io](https://streamlit.io)
2. Click "Deploy an app"
3. Select your GitHub repo and `app.py` as the main file

### Step 3: Configure Secrets
In your Streamlit Cloud dashboard:
1. Go to **Settings** → **Secrets**
2. Paste the following and update with your remote database credentials:

```toml
DB_HOST = "your-remote-db-host.com"
DB_PORT = "5432"
DB_NAME = "hospital_db"
DB_USER = "postgres"
DB_PASSWORD = "your_secure_password"
```

### Recommended Hosting Options for PostgreSQL

#### Option A: Heroku PostgreSQL (Free tier available)
- Sign up at [heroku.com](https://heroku.com)
- Create a PostgreSQL add-on
- Copy the connection string to your Streamlit Secrets

#### Option B: AWS RDS
- Create an RDS PostgreSQL instance
- Allow Streamlit Cloud IP in security group
- Add credentials to Streamlit Secrets

#### Option C: Render.com (Free PostgreSQL)
- Sign up at [render.com](https://render.com)
- Create a PostgreSQL database
- Update Streamlit Secrets with connection details

---

## App Features

- **Patients**: View patient records
- **Doctors**: View doctor information
- **Treatments**: View treatment details
- **Payments**: View payment records
- **Reports**: Generate treatment reports and billing summaries

---

## Database Schema

- `patients`: Patient information
- `doctors`: Doctor details and specialization
- `treatments`: Treatment records with patient/doctor references
- `payments`: Payment records

---

## Troubleshooting

### "relation 'patients' does not exist"
- Run `python setup_db_fixed.py` to initialize tables

### "Database connection failed" on Streamlit Cloud
- Verify Streamlit Secrets are set correctly
- Check that your PostgreSQL server allows remote connections
- Ensure the firewall/security group allows Streamlit Cloud IP

### Local connection errors
- Ensure PostgreSQL is running: `psql -U postgres`
- Check `.env` file credentials match your PostgreSQL setup
