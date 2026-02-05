

-- Create and use the database
CREATE DATABASE hospital_db;
USE hospital_db;

-- ---------------------------------
-- FIX IS HERE
-- Renamed to 'patients' and added 'created_at'
-- ---------------------------------
CREATE TABLE patients (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(200),
  age INT,
  mobile VARCHAR(30),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- ---------------------------------

CREATE TABLE Doctor(
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(200),
  specialization VARCHAR(100),
  mobile VARCHAR(30),
  salary DECIMAL(10,2)
);

CREATE TABLE Rooms (
  Room_no INT PRIMARY KEY,
  Room_type VARCHAR(50),
  Capacity INT,
  Availability INT
);

CREATE TABLE Pharmacy(
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(200),
  location VARCHAR(200)
);

CREATE TABLE Treatment(
  id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT,
  medicine VARCHAR(200),
  date DATE,
  type VARCHAR(100),
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE SET NULL
);

CREATE TABLE Test(
  id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT,
  test_name VARCHAR(200),
  cost DECIMAL(10,2),
  report TEXT,
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE SET NULL
);
CREATE TABLE Appointment (
  id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT,
  doctor_id INT,
  appointment_date DATETIME,
  reason VARCHAR(255),
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE SET NULL,
  FOREIGN KEY (doctor_id) REFERENCES Doctor(id) ON DELETE SET NULL
);


INSERT INTO Patients (id,name, Age, Mobile) VALUES
(1, 'Rayyan Shaikh', 19, '9876543210'),
(2, 'Darsh Sharma', 20, '9123456780'),
(3, 'Cheeku dosanjh', 19, '9812345678'),
(4, 'Anaya Kanti', 13,'9001122334'),
(5, 'Karan Patel', 30, '9061522318'),
(6, 'Rohan Mehta', 25, '9872953210'),
(7, 'Tanmay Singh', 28, '9120076780'),
(8, 'Naman Mathur', 29, '9812319378'),
(9, 'Arpit Wadhwan', 21,'8621122334'),
(10, 'Sunny Jha', 22, '7701522318'),
 (11, 'Apurva Jha', 24, '9061368118');

INSERT INTO Doctor (id,name , Specialization, mobile,salary ) VALUES
(101, 'Dr. Krish Shaw', 'Cardiologist', '8291056321',100000),
(102, 'Dr. Tanvi Sheth', 'Dermatologist', '9811122233',120000),
(103, 'Dr. Meet Shah', 'Orthopedic', '9900876543',90000),
(104, 'Dr. Kapil Patil', 'Neurologist', '9776655443',95000),
(105, 'Dr. Rohit Malhotra', 'General Physician', '9556677889',50000);

INSERT INTO Rooms(Room_no, Capacity, Availability, Room_type) VALUES
(301, 2, 1, 'Emergency'),
(302, 4, 3, 'General'),       
(303, 3, 2, 'Operation'),    
(304, 1, 0, 'ICU');   

INSERT INTO Pharmacy VALUES
(2001, 'Metformin', 'First Floor'),
(2002, 'Cetirizine', 'Third Floor'),
(2003, 'Acetaminophen', 'Ground Floor'),
(2004, 'Advin', 'Second Floor'),
(2005,'Wikoryl','First Floor');

