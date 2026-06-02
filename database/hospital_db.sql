-- ============================================================
-- HOSPITAL MANAGEMENT SYSTEM - DATABASE SCHEMA
-- BCA Group Project | Advanced Java
-- Database: MySQL 8.x
-- ============================================================

-- Create and use the database
CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

-- ============================================================
-- TABLE: department
-- ============================================================
CREATE TABLE IF NOT EXISTS department (
    dept_id     INT AUTO_INCREMENT PRIMARY KEY,
    dept_name   VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE: admin
-- ============================================================
CREATE TABLE IF NOT EXISTS admin (
    admin_id    INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,   -- BCrypt hashed
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    phone       VARCHAR(15),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE: doctor
-- ============================================================
CREATE TABLE IF NOT EXISTS doctor (
    doctor_id       INT AUTO_INCREMENT PRIMARY KEY,
    full_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(100) NOT NULL UNIQUE,
    password        VARCHAR(255) NOT NULL,   -- BCrypt hashed
    phone           VARCHAR(15)  NOT NULL,
    specialization  VARCHAR(100) NOT NULL,
    qualification   VARCHAR(150),
    experience      INT DEFAULT 0,           -- years
    consultation_fee DECIMAL(10,2) DEFAULT 500.00,
    dept_id         INT,
    gender          ENUM('Male','Female','Other') DEFAULT 'Male',
    status          ENUM('Active','Inactive') DEFAULT 'Active',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id) ON DELETE SET NULL
);

-- ============================================================
-- TABLE: patient
-- ============================================================
CREATE TABLE IF NOT EXISTS patient (
    patient_id  INT AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,   -- BCrypt hashed
    phone       VARCHAR(15)  NOT NULL,
    dob         DATE,
    gender      ENUM('Male','Female','Other') DEFAULT 'Male',
    blood_group VARCHAR(5),
    address     TEXT,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE: appointment
-- ============================================================
CREATE TABLE IF NOT EXISTS appointment (
    appointment_id  INT AUTO_INCREMENT PRIMARY KEY,
    patient_id      INT NOT NULL,
    doctor_id       INT NOT NULL,
    appointment_date DATE NOT NULL,
    time_slot       VARCHAR(20) NOT NULL,   -- e.g. "10:00 AM"
    reason          TEXT,
    status          ENUM('Pending','Confirmed','Completed','Cancelled') DEFAULT 'Pending',
    notes           TEXT,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id)  REFERENCES doctor(doctor_id)   ON DELETE CASCADE
);

-- ============================================================
-- TABLE: prescription
-- ============================================================
CREATE TABLE IF NOT EXISTS prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id  INT NOT NULL,
    doctor_id       INT NOT NULL,
    patient_id      INT NOT NULL,
    diagnosis       TEXT NOT NULL,
    medicines       TEXT,           -- comma-separated or JSON string
    instructions    TEXT,
    follow_up_date  DATE,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id)      REFERENCES doctor(doctor_id)           ON DELETE CASCADE,
    FOREIGN KEY (patient_id)     REFERENCES patient(patient_id)         ON DELETE CASCADE
);

-- ============================================================
-- TABLE: billing
-- ============================================================
CREATE TABLE IF NOT EXISTS billing (
    bill_id             INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id      INT NOT NULL,
    patient_id          INT NOT NULL,
    consultation_fee    DECIMAL(10,2) DEFAULT 0.00,
    medicine_charges    DECIMAL(10,2) DEFAULT 0.00,
    test_charges        DECIMAL(10,2) DEFAULT 0.00,
    other_charges       DECIMAL(10,2) DEFAULT 0.00,
    total_amount        DECIMAL(10,2) DEFAULT 0.00,
    payment_status      ENUM('Pending','Paid','Cancelled') DEFAULT 'Pending',
    payment_date        TIMESTAMP NULL,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id) ON DELETE CASCADE,
    FOREIGN KEY (patient_id)     REFERENCES patient(patient_id)         ON DELETE CASCADE
);

-- ============================================================
-- TABLE: login_audit (optional - tracks login history)
-- ============================================================
CREATE TABLE IF NOT EXISTS login_audit (
    audit_id    INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NOT NULL,
    user_type   ENUM('Admin','Doctor','Patient') NOT NULL,
    login_time  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address  VARCHAR(50),
    status      ENUM('Success','Failed') DEFAULT 'Success'
);

-- ============================================================
-- SAMPLE DATA
-- ============================================================

-- Departments
INSERT INTO department (dept_name, description) VALUES
('Cardiology',       'Heart and cardiovascular diseases'),
('Neurology',        'Brain and nervous system disorders'),
('Orthopedics',      'Bone, joint and muscle conditions'),
('Pediatrics',       'Medical care for infants and children'),
('General Medicine', 'General health and common illnesses'),
('Dermatology',      'Skin, hair and nail conditions'),
('Gynecology',       'Women reproductive health');

-- Admin (password: admin123 - VERIFIED BCrypt hash)
INSERT INTO admin (username, password, full_name, email, phone) VALUES
('admin', '$2a$10$3EyjNLybQL88nc7YuoGNw.s.YVDoH9QG3UNR7gPuzr4KgoMAZvFk2', 'System Administrator', 'admin@hospital.com', '9999999999');

-- Doctors (password: doctor123 - VERIFIED BCrypt hash)
INSERT INTO doctor (full_name, email, password, phone, specialization, qualification, experience, consultation_fee, dept_id, gender) VALUES
('Dr. Rajesh Sharma',   'rajesh@hospital.com',  '$2a$10$ZsfNFv.LvjpFi3jOh0wGhu9lEPAb5H4gTkoxsuQXMncjRByZjEY1i', '9876543210', 'Cardiologist',     'MBBS, MD (Cardiology)',   10, 800.00, 1, 'Male'),
('Dr. Priya Mehta',     'priya@hospital.com',   '$2a$10$ZsfNFv.LvjpFi3jOh0wGhu9lEPAb5H4gTkoxsuQXMncjRByZjEY1i', '9876543211', 'Neurologist',      'MBBS, DM (Neurology)',    8,  900.00, 2, 'Female'),
('Dr. Amit Verma',      'amit@hospital.com',    '$2a$10$ZsfNFv.LvjpFi3jOh0wGhu9lEPAb5H4gTkoxsuQXMncjRByZjEY1i', '9876543212', 'Orthopedic',       'MBBS, MS (Ortho)',        12, 700.00, 3, 'Male'),
('Dr. Sunita Patel',    'sunita@hospital.com',  '$2a$10$ZsfNFv.LvjpFi3jOh0wGhu9lEPAb5H4gTkoxsuQXMncjRByZjEY1i', '9876543213', 'Pediatrician',     'MBBS, MD (Pediatrics)',   6,  600.00, 4, 'Female'),
('Dr. Vikram Singh',    'vikram@hospital.com',  '$2a$10$ZsfNFv.LvjpFi3jOh0wGhu9lEPAb5H4gTkoxsuQXMncjRByZjEY1i', '9876543214', 'General Physician','MBBS, MD',                5,  500.00, 5, 'Male');

-- Patients (password: patient123 - VERIFIED BCrypt hash)
INSERT INTO patient (full_name, email, password, phone, dob, gender, blood_group, address) VALUES
('Rahul Kumar',   'rahul@gmail.com',   '$2a$10$QHBPQealEv9TRtVtTWkfJ.yobBC6V2OmIX2eJctWKbreOaDU2gxiu', '8888888881', '1995-05-15', 'Male',   'B+', '123 MG Road, Delhi'),
('Anjali Singh',  'anjali@gmail.com',  '$2a$10$QHBPQealEv9TRtVtTWkfJ.yobBC6V2OmIX2eJctWKbreOaDU2gxiu', '8888888882', '1998-08-22', 'Female', 'O+', '456 Park Street, Mumbai'),
('Suresh Gupta',  'suresh@gmail.com',  '$2a$10$QHBPQealEv9TRtVtTWkfJ.yobBC6V2OmIX2eJctWKbreOaDU2gxiu', '8888888883', '1980-12-10', 'Male',   'A+', '789 Lake View, Pune');

-- ============================================================
-- VERIFIED CREDENTIALS (BCrypt hashed, tested and confirmed):
--   Admin   → username : admin               | password : admin123
--   Doctor  → email    : rajesh@hospital.com | password : doctor123
--   Patient → email    : rahul@gmail.com     | password : patient123
-- ============================================================
