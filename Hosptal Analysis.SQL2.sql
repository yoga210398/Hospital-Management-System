CREATE DATABASE Hospital Patient & Billing Analysis;
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    admission_date DATE,
    discharge_date DATE
);
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100)
);
CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    disease VARCHAR(100),
    cost INT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    patient_id INT,
    amount INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
INSERT INTO Doctors VALUES
(101, 'Dr. Yoga',   'Cardiology'),
(102, 'Dr. Arjun',  'General Medicine'),
(103, 'Dr. Nive',   'Surgery Specialist'),
(104, 'Dr. Afreen','General Medicine'),
(105, 'Dr. Kumar', 'Orthopedics'),
(106, 'Dr. Priya', 'Nephrology'),
(107, 'Dr. Suresh','Neurology'),
(108, 'Dr. Meena', 'Pulmonology'),
(109, 'Dr. Ramesh','Rheumatology'),
(110, 'Dr. Anita', 'Gastroenterology'),
(111, 'Dr. Vikas', 'Dermatology'),
(112, 'Dr. Rahul',  'ENT Specialist'),
(113, 'Dr. Neha',   'Pediatrics'),
(114, 'Dr. Karthik','Oncology'),
(115, 'Dr. Swathi', 'Gynecology');

INSERT INTO Patients VALUES (1, 'Ravi Kumar', 'Male', 45, '2024-01-10', '2024-01-18'), 
(2, 'Anjali Devi', 'Female', 30, '2024-02-05', '2024-02-07'),
(3, 'Suresh', 'Male', 60, '2024-03-12', '2024-03-25'),
(4, 'Meena Sharma', 'Female', 28, '2024-01-15', '2024-01-20'),
(5, 'Arun Raj', 'Male', 52, '2024-01-18', '2024-01-30'),
(6, 'Kavitha R', 'Female', 35, '2024-02-01', '2024-02-10'),
(7, 'Vijay Singh', 'Male', 40, '2024-02-12', '2024-02-18'),
(8, 'Priya Nair', 'Female', 26, '2024-02-20', '2024-02-22'),
(9, 'Ramesh Patel', 'Male', 55, '2024-03-01', '2024-03-12'),
(10, 'Sunita Rao', 'Female', 48, '2024-03-05', '2024-03-15'),
(11, 'Amit Verma', 'Male', 33, '2024-03-10', '2024-03-14'),
(12, 'Neha Gupta', 'Female', 29, '2024-03-18', '2024-03-21'),
(13, 'Karthik M', 'Male', 38, '2024-04-01', '2024-04-08'),
(14, 'Lakshmi Devi', 'Female', 62, '2024-04-05', '2024-04-20'),
(15, 'Sanjay Das', 'Male', 47, '2024-04-10', '2024-04-17'),
(16, 'Pooja Mehta', 'Female', 31, '2024-04-15', '2024-04-18'),
(17, 'Mohit Jain', 'Male', 36, '2024-04-20', '2024-04-25'),
(18, 'Anitha S', 'Female', 42, '2024-04-22', '2024-04-30');
INSERT INTO Payments VALUES
(201, 1, 50000, '2024-01-18', 'Insurance'),
(202, 2, 5000,  '2024-02-07', 'Cash'),
(203, 3, 20000, '2024-03-25', 'Card'),
(204, 4, 15000, '2024-01-22', 'UPI'),
(205, 5, 30000, '2024-02-15', 'Insurance'),
(206, 6, 8000,  '2024-02-20', 'Cash'),
(207, 7, 12000, '2024-03-01', 'Card'),
(208, 8, 45000, '2024-03-05', 'Insurance'),
(209, 9, 6000,  '2024-03-10', 'UPI'),
(210, 10, 10000,'2024-03-12', 'Cash'),
(211, 11, 25000,'2024-03-15', 'Card'),
(212, 12, 18000,'2024-03-18', 'Insurance'),
(213, 13, 9000, '2024-03-20', 'UPI'),
(214, 14, 22000,'2024-03-22', 'Cash'),
(215, 15, 35000,'2024-03-25', 'Card');

INSERT INTO Treatments VALUES
(1001, 1, 101, 'Heart Disease', 50000),
(1002, 2, 102, 'Fever', 5000),
(1003, 3, 102, 'Diabetes', 20000),
(1004, 4, 103, 'Hypertension', 15000),
(1005, 5, 104, 'Asthma', 12000),
(1006, 6, 101, 'Cardiac Arrest', 75000),
(1007, 7, 105, 'Migraine', 8000),
(1008, 8, 106, 'Fracture', 30000),
(1009, 9, 107, 'Kidney Stone', 25000),
(1010, 10,108, 'Pneumonia', 18000),
(1011, 11,109, 'Anemia', 9000),
(1012, 12,110, 'Thyroid Disorder', 14000),
(1013, 13,111, 'Liver Infection', 22000),
(1014, 14,112, 'Back Pain', 7000),
(1015, 15,113, 'Dengue Fever', 16000);
SELECT * FROM patients;
SELECT * FROM doctors;
SELECT * FROM treatments;
SELECT * FROM payments;

SELECT 
p.patient_name,
d.doctor_name,
t.disease,
t.cost
FROM treatments t

JOIN patients p ON t.patient_id = p.patient_id
JOIN doctors d ON t.doctor_id = d.doctor_id;
SELECT 
p.patient_name,
SUM(t.cost) AS total_bill
FROM treatments t
JOIN patients p ON t.patient_id = p.patient_id
GROUP BY p.patient_name;

SELECT 
payment_method,
COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method;

-- Show all tables
\dt

-- Describe table
\d patients

-- Delete table
DROP TABLE patients;

-- Delete database
DROP DATABASE hospital_db;

SELECT
    d.doctor_name,
    COUNT(*) AS patients_treated
FROM treatments t
JOIN doctors d
ON t.doctor_id = d.doctor_id

GROUP BY d.doctor_name;
SELECT
    patient_name,
    discharge_date - admission_date AS stay_days
FROM patients;
SELECT
    p.patient_name,
    p.gender,
    p.age,
    d.doctor_name,
    d.specialization,
    t.diagnosis,
    t.treatment_cost,
    pay.payment_mode
FROM treatments t
JOIN patients p ON t.patient_id = p.patient_id
JOIN doctors d ON t.doctor_id = d.doctor_id
JOIN payments pay ON p.patient_id = pay.patient_id;



