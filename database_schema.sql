-- Smile Dental Management System Database Schema
-- MySQL Database Schema

-- Create database
CREATE DATABASE IF NOT EXISTS smile_dental;
USE smile_dental;

-- Create clinics table
CREATE TABLE clinics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    phone VARCHAR(50),
    email VARCHAR(255),
    website VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create users table
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    role ENUM('ADMIN', 'RECEPTIONIST', 'DENTIST', 'PATIENT', 'BILLING_ASSISTANT') NOT NULL,
    phone VARCHAR(50),
    address TEXT,
    date_of_birth DATE,
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    clinic_id INT DEFAULT 1,
    FOREIGN KEY (clinic_id) REFERENCES clinics(id)
);

-- Create patients table
CREATE TABLE patients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(50),
    address TEXT,
    date_of_birth DATE,
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    blood_group VARCHAR(10),
    emergency_contact VARCHAR(100),
    emergency_phone VARCHAR(50),
    medical_history TEXT,
    allergies TEXT,
    insurance_provider VARCHAR(100),
    insurance_number VARCHAR(50),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    clinic_id INT DEFAULT 1,
    FOREIGN KEY (clinic_id) REFERENCES clinics(id)
);

-- Create schedules table
CREATE TABLE schedules (
    id INT PRIMARY KEY AUTO_INCREMENT,
    dentist_id INT NOT NULL,
    schedule_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    day_of_week VARCHAR(20),
    is_available BOOLEAN DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    clinic_id INT DEFAULT 1,
    FOREIGN KEY (dentist_id) REFERENCES users(id),
    FOREIGN KEY (clinic_id) REFERENCES clinics(id)
);

-- Create appointments table
CREATE TABLE appointments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id VARCHAR(20) UNIQUE NOT NULL,
    patient_id INT NOT NULL,
    dentist_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    appointment_type ENUM('CHECKUP', 'CLEANING', 'FILLING', 'EXTRACTION', 'ROOT_CANAL', 'CROWN', 'BRIDGE', 'IMPLANT', 'ORTHODONTICS', 'EMERGENCY', 'OTHER') NOT NULL,
    status ENUM('SCHEDULED', 'CONFIRMED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED', 'NO_SHOW') DEFAULT 'SCHEDULED',
    notes TEXT,
    treatment_notes TEXT,
    cost DECIMAL(10,2) DEFAULT 0.00,
    payment_status ENUM('PENDING', 'PARTIAL', 'PAID', 'REFUNDED') DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    clinic_id INT DEFAULT 1,
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (dentist_id) REFERENCES users(id),
    FOREIGN KEY (clinic_id) REFERENCES clinics(id)
);

-- Create billing table
CREATE TABLE billing (
    id INT PRIMARY KEY AUTO_INCREMENT,
    invoice_number VARCHAR(20) UNIQUE NOT NULL,
    patient_id INT NOT NULL,
    appointment_id INT,
    total_amount DECIMAL(10,2) NOT NULL,
    paid_amount DECIMAL(10,2) DEFAULT 0.00,
    balance_amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('CASH', 'CREDIT_CARD', 'DEBIT_CARD', 'INSURANCE', 'BANK_TRANSFER', 'CHECK', 'OTHER'),
    payment_status ENUM('PENDING', 'PARTIAL', 'PAID', 'OVERDUE', 'CANCELLED') DEFAULT 'PENDING',
    due_date DATE,
    payment_date DATE,
    description TEXT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    clinic_id INT DEFAULT 1,
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (appointment_id) REFERENCES appointments(id),
    FOREIGN KEY (clinic_id) REFERENCES clinics(id)
);

-- Create support_messages table
CREATE TABLE support_messages (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    subject VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    status ENUM('NEW', 'IN_PROGRESS', 'RESOLVED', 'CLOSED') DEFAULT 'NEW',
    priority ENUM('LOW', 'MEDIUM', 'HIGH', 'URGENT') DEFAULT 'MEDIUM',
    assigned_to INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    clinic_id INT DEFAULT 1,
    FOREIGN KEY (assigned_to) REFERENCES users(id),
    FOREIGN KEY (clinic_id) REFERENCES clinics(id)
);

-- Insert default clinic
INSERT INTO clinics (name, address, phone, email, website) VALUES 
('Smile Dental Clinic', '123 Main Street, City, State 12345', '+1-555-123-4567', 'info@smiledental.com', 'www.smiledental.com');

-- Insert default admin user
INSERT INTO users (username, email, password, first_name, last_name, role, phone, clinic_id) VALUES 
('admin', 'admin@smiledental.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'Admin', 'User', 'ADMIN', '+1-555-123-4567', 1);

-- Insert sample users for different roles
INSERT INTO users (username, email, password, first_name, last_name, role, phone, clinic_id) VALUES 
('receptionist', 'receptionist@smiledental.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'Sarah', 'Johnson', 'RECEPTIONIST', '+1-555-123-4568', 1),
('dentist1', 'dr.smith@smiledental.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'Dr. John', 'Smith', 'DENTIST', '+1-555-123-4569', 1),
('dentist2', 'dr.jones@smiledental.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'Dr. Mary', 'Jones', 'DENTIST', '+1-555-123-4570', 1),
('billing', 'billing@smiledental.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'Mike', 'Wilson', 'BILLING_ASSISTANT', '+1-555-123-4571', 1),
('patient1', 'john.doe@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'John', 'Doe', 'PATIENT', '+1-555-123-4572', 1);

-- Insert sample patients
INSERT INTO patients (patient_id, first_name, last_name, email, phone, address, date_of_birth, gender, blood_group, emergency_contact, emergency_phone, medical_history, allergies, insurance_provider, insurance_number) VALUES 
('P000001', 'John', 'Doe', 'john.doe@email.com', '+1-555-123-4572', '123 Oak Street, City, State 12345', '1985-03-15', 'MALE', 'O+', 'Jane Doe', '+1-555-123-4573', 'Hypertension, Diabetes', 'Penicillin', 'Blue Cross', 'BC123456789'),
('P000002', 'Jane', 'Smith', 'jane.smith@email.com', '+1-555-123-4574', '456 Pine Avenue, City, State 12345', '1990-07-22', 'FEMALE', 'A+', 'Bob Smith', '+1-555-123-4575', 'Asthma', 'Latex', 'Aetna', 'AE987654321'),
('P000003', 'Michael', 'Johnson', 'michael.johnson@email.com', '+1-555-123-4576', '789 Elm Road, City, State 12345', '1978-11-08', 'MALE', 'B+', 'Lisa Johnson', '+1-555-123-4577', 'None', 'None', 'Cigna', 'CI456789123'),
('P000004', 'Sarah', 'Williams', 'sarah.williams@email.com', '+1-555-123-4578', '321 Maple Drive, City, State 12345', '1992-04-30', 'FEMALE', 'AB+', 'Tom Williams', '+1-555-123-4579', 'Heart condition', 'Sulfa drugs', 'UnitedHealth', 'UH789123456'),
('P000005', 'David', 'Brown', 'david.brown@email.com', '+1-555-123-4580', '654 Cedar Lane, City, State 12345', '1983-09-12', 'MALE', 'O-', 'Amy Brown', '+1-555-123-4581', 'High cholesterol', 'Iodine', 'Humana', 'HU321654987');

-- Insert sample schedules
INSERT INTO schedules (dentist_id, schedule_date, start_time, end_time, day_of_week, is_available, notes) VALUES 
(3, CURDATE(), '09:00:00', '17:00:00', 'Monday', TRUE, 'Regular office hours'),
(3, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '09:00:00', '17:00:00', 'Tuesday', TRUE, 'Regular office hours'),
(3, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '09:00:00', '17:00:00', 'Wednesday', TRUE, 'Regular office hours'),
(4, CURDATE(), '10:00:00', '18:00:00', 'Monday', TRUE, 'Regular office hours'),
(4, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '10:00:00', '18:00:00', 'Tuesday', TRUE, 'Regular office hours'),
(4, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '10:00:00', '18:00:00', 'Wednesday', TRUE, 'Regular office hours');

-- Insert sample appointments
INSERT INTO appointments (appointment_id, patient_id, dentist_id, appointment_date, appointment_time, appointment_type, status, notes, cost) VALUES 
('APT000001', 1, 3, CURDATE(), '10:00:00', 'CHECKUP', 'SCHEDULED', 'Regular checkup', 150.00),
('APT000002', 2, 3, CURDATE(), '11:00:00', 'CLEANING', 'SCHEDULED', 'Dental cleaning', 120.00),
('APT000003', 3, 4, CURDATE(), '14:00:00', 'FILLING', 'SCHEDULED', 'Cavity filling', 200.00),
('APT000004', 4, 4, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '09:00:00', 'EXTRACTION', 'SCHEDULED', 'Wisdom tooth extraction', 350.00),
('APT000005', 5, 3, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '15:00:00', 'ROOT_CANAL', 'SCHEDULED', 'Root canal treatment', 800.00);

-- Insert sample billing records
INSERT INTO billing (invoice_number, patient_id, appointment_id, total_amount, paid_amount, balance_amount, payment_method, payment_status, due_date, description) VALUES 
('INV000001', 1, 1, 150.00, 0.00, 150.00, NULL, 'PENDING', DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Regular checkup - Dr. Smith'),
('INV000002', 2, 2, 120.00, 120.00, 0.00, 'CREDIT_CARD', 'PAID', CURDATE(), 'Dental cleaning - Dr. Smith'),
('INV000003', 3, 3, 200.00, 100.00, 100.00, 'CASH', 'PARTIAL', DATE_ADD(CURDATE(), INTERVAL 15 DAY), 'Cavity filling - Dr. Jones'),
('INV000004', 4, 4, 350.00, 0.00, 350.00, NULL, 'PENDING', DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Wisdom tooth extraction - Dr. Jones'),
('INV000005', 5, 5, 800.00, 0.00, 800.00, NULL, 'PENDING', DATE_ADD(CURDATE(), INTERVAL 30 DAY), 'Root canal treatment - Dr. Smith');

-- Insert sample support messages
INSERT INTO support_messages (name, email, subject, message, status, priority) VALUES 
('Alice Johnson', 'alice.johnson@email.com', 'Appointment Rescheduling', 'I need to reschedule my appointment for next week. Please let me know available slots.', 'NEW', 'MEDIUM'),
('Robert Davis', 'robert.davis@email.com', 'Insurance Question', 'I have a question about my insurance coverage for dental procedures.', 'NEW', 'LOW'),
('Emily Wilson', 'emily.wilson@email.com', 'Emergency Dental Issue', 'I have severe tooth pain and need immediate attention.', 'NEW', 'URGENT');

-- Create indexes for better performance
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_patients_patient_id ON patients(patient_id);
CREATE INDEX idx_patients_email ON patients(email);
CREATE INDEX idx_appointments_appointment_id ON appointments(appointment_id);
CREATE INDEX idx_appointments_patient_id ON appointments(patient_id);
CREATE INDEX idx_appointments_dentist_id ON appointments(dentist_id);
CREATE INDEX idx_appointments_date ON appointments(appointment_date);
CREATE INDEX idx_appointments_status ON appointments(status);
CREATE INDEX idx_billing_invoice_number ON billing(invoice_number);
CREATE INDEX idx_billing_patient_id ON billing(patient_id);
CREATE INDEX idx_billing_status ON billing(payment_status);
CREATE INDEX idx_schedules_dentist_id ON schedules(dentist_id);
CREATE INDEX idx_schedules_date ON schedules(schedule_date);
CREATE INDEX idx_support_messages_status ON support_messages(status);
CREATE INDEX idx_support_messages_priority ON support_messages(priority);

-- Create views for common queries
CREATE VIEW v_appointment_details AS
SELECT 
    a.id,
    a.appointment_id,
    a.appointment_date,
    a.appointment_time,
    a.appointment_type,
    a.status,
    a.cost,
    a.payment_status,
    p.first_name as patient_first_name,
    p.last_name as patient_last_name,
    p.phone as patient_phone,
    p.email as patient_email,
    u.first_name as dentist_first_name,
    u.last_name as dentist_last_name,
    u.phone as dentist_phone
FROM appointments a
LEFT JOIN patients p ON a.patient_id = p.id
LEFT JOIN users u ON a.dentist_id = u.id;

CREATE VIEW v_billing_details AS
SELECT 
    b.id,
    b.invoice_number,
    b.total_amount,
    b.paid_amount,
    b.balance_amount,
    b.payment_status,
    b.due_date,
    p.first_name as patient_first_name,
    p.last_name as patient_last_name,
    p.phone as patient_phone,
    p.email as patient_email,
    a.appointment_type,
    a.appointment_date
FROM billing b
LEFT JOIN patients p ON b.patient_id = p.id
LEFT JOIN appointments a ON b.appointment_id = a.id;

-- Create stored procedures for common operations
DELIMITER //

CREATE PROCEDURE GetUpcomingAppointments()
BEGIN
    SELECT * FROM v_appointment_details 
    WHERE appointment_date >= CURDATE() 
    AND status IN ('SCHEDULED', 'CONFIRMED')
    ORDER BY appointment_date, appointment_time;
END //

CREATE PROCEDURE GetOverdueBilling()
BEGIN
    SELECT * FROM v_billing_details 
    WHERE due_date < CURDATE() 
    AND payment_status IN ('PENDING', 'PARTIAL')
    ORDER BY due_date ASC;
END //

CREATE PROCEDURE GetTodayAppointments()
BEGIN
    SELECT * FROM v_appointment_details 
    WHERE appointment_date = CURDATE()
    ORDER BY appointment_time;
END //

CREATE PROCEDURE GetPatientAppointments(IN patient_id INT)
BEGIN
    SELECT * FROM v_appointment_details 
    WHERE patient_id = patient_id
    ORDER BY appointment_date DESC, appointment_time DESC;
END //

CREATE PROCEDURE GetDentistAppointments(IN dentist_id INT)
BEGIN
    SELECT * FROM v_appointment_details 
    WHERE dentist_id = dentist_id
    ORDER BY appointment_date DESC, appointment_time DESC;
END //

DELIMITER ;

-- Grant permissions (adjust as needed for your setup)
-- GRANT ALL PRIVILEGES ON smile_dental.* TO 'your_username'@'localhost';
-- FLUSH PRIVILEGES; 