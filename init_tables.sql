-- Cleaned SQL: create necessary tables and insert sample data

CREATE TABLE IF NOT EXISTS patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    admission_date DATE,
    discharge_date DATE
);

CREATE TABLE IF NOT EXISTS doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS treatments (
    treatment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    disease VARCHAR(100),
    cost INT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT PRIMARY KEY,
    patient_id INT,
    amount INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

-- Sample inserts (column lists to avoid ordering issues)
INSERT INTO doctors (doctor_id, doctor_name, specialization) VALUES
(101, 'Dr. Yoga',   'Cardiology'),
(102, 'Dr. Arjun',  'General Medicine'),
(103, 'Dr. Nive',   'Surgery Specialist'),
(104, 'Dr. Afreen','General Medicine'),
(105, 'Dr. Kumar', 'Orthopedics');

INSERT INTO patients (patient_id, patient_name, gender, age, admission_date, discharge_date) VALUES
(1, 'Ravi Kumar', 'Male', 45, '2024-01-10', '2024-01-18'),
(2, 'Anjali Devi', 'Female', 30, '2024-02-05', '2024-02-07'),
(3, 'Suresh', 'Male', 60, '2024-03-12', '2024-03-25');

INSERT INTO treatments (treatment_id, patient_id, doctor_id, disease, cost) VALUES
(1001, 1, 101, 'Heart Disease', 50000),
(1002, 2, 102, 'Fever', 5000),
(1003, 3, 102, 'Diabetes', 20000);

INSERT INTO payments (payment_id, patient_id, amount, payment_date, payment_method) VALUES
(201, 1, 50000, '2024-01-18', 'Insurance'),
(202, 2, 5000,  '2024-02-07', 'Cash');

-- End of cleaned SQL
