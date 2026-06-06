CREATE DATABASE IF NOT EXISTS Training;
USE Training;

DROP TABLE IF EXISTS transaction;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS customer1;
DROP TABLE IF EXISTS account;
DROP TABLE IF EXISTS account_type;
DROP TABLE IF EXISTS branch;
DROP TABLE IF EXISTS employee_info;
DROP TABLE IF EXISTS dept_info;
DROP TABLE IF EXISTS employee_category;
DROP TABLE IF EXISTS salary_info;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS Airline;
DROP TABLE IF EXISTS Airplane;
DROP TABLE IF EXISTS Flight;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS CabinCrew ;
DROP TABLE IF EXISTS Flight1 ;

CREATE TABLE transaction (
    Transaction_ID DECIMAL(10,0),
    Account_ID DECIMAL(10,0),
    Transaction_Date DATE,
    Amount DECIMAL(10,2),
    Transaction_Type VARCHAR(100)
);

CREATE TABLE customer (
    id INT,
    name VARCHAR(100),
    mobile_number BIGINT,
    email VARCHAR(50)
);

CREATE TABLE customer1 (
    Customer_ID DECIMAL(10,0),
    First_Name VARCHAR(100),
    Last_Name VARCHAR(100),
    Contact VARCHAR(100),
    Email VARCHAR(100)
);

CREATE TABLE account_type (
    Account_Type_ID DECIMAL(10,0),
    Account_Type_Name VARCHAR(100)
);

CREATE TABLE branch (
    Branch_ID DECIMAL(10,0),
    Name VARCHAR(100),
    Address VARCHAR(100),
    Contact VARCHAR(100)
);

CREATE TABLE account (
    Account_ID DECIMAL(10,0),
    Customer_ID DECIMAL(10,0),
    Branch_ID DECIMAL(10,0),
    Account_Type_ID DECIMAL(10,0),
    Balance DECIMAL(10,2)
);

CREATE TABLE employee_info (
    EMPID VARCHAR(10),
    EMPNAME VARCHAR(20),
    DEPTID VARCHAR(10),
    JOINING_DATE DATE,
    DOB DATE,
    YRS_OF_EXP DECIMAL(10,0),
    EMPLOYEE_CATEGORY VARCHAR(10)
);

CREATE TABLE dept_info (
    DEPTID VARCHAR(10),
    DEPTNAME VARCHAR(50)
);

CREATE TABLE employee_category (
    EMPLOYEE_CATEGORY VARCHAR(10),
    CL DECIMAL(10,0),
    SL DECIMAL(10,0),
    EL DECIMAL(10,0)
);

CREATE TABLE salary_info (
    EMPLOYEE_CATEGORY VARCHAR(10),
    BASIC DECIMAL(10,2),
    TRAVELLING_ALLOWANCE DECIMAL(10,2),
    DEARNESS_ALLOWANCE DECIMAL(10,2),
    HOUSE_RENT_ALLOWANCE DECIMAL(10,2),
    LOCATION_ALLOWANCE DECIMAL(10,2),
    MEDICAL_ALLOWANCE DECIMAL(10,2),
    PF DECIMAL(10,2),
    PROFESSIONAL_TAX DECIMAL(10,2),
    INSURANCE DECIMAL(10,2)
);
CREATE TABLE student1 (
    student_id DECIMAL(10,0),
    last_name VARCHAR(40),
    first_name VARCHAR(40),
    email VARCHAR(100),
    phone DECIMAL(20,0)
);

CREATE TABLE course (
    course_id DECIMAL(10,0),
    name VARCHAR(40),
    type VARCHAR(30),
    term DECIMAL(10,0)
);

CREATE TABLE instructor (
    instructor_id DECIMAL(10,0),
    last_name VARCHAR(40),
    first_name VARCHAR(40),
    type VARCHAR(40),
    dept_id DECIMAL(10,0)
);

CREATE TABLE department (
    dept_id DECIMAL(10,0),
    name VARCHAR(40)
);

CREATE TABLE schedule (
    schedule_id DECIMAL(10,0),
    day VARCHAR(20),
    starttime TIME,
    endtime TIME
);

CREATE TABLE section (
    section_id DECIMAL(10,0),
    course_id DECIMAL(10,0),
    schedule_id DECIMAL(10,0),
    instructor_id DECIMAL(10,0),
    room VARCHAR(20)
);

CREATE TABLE registration (
    reg_id DECIMAL(10,0),
    reg_year DECIMAL(10,0),
    reg_date DATE,
    student_id DECIMAL(10,0),
    section_id DECIMAL(10,0),
    midterm_grade VARCHAR(10),
    fullterm_grade VARCHAR(10)
);
CREATE TABLE staff (
    staff_id INT,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    position VARCHAR(50),
    salary DECIMAL(10,2)
);
CREATE TABLE Airline (
    airline_id INT PRIMARY KEY,
    name VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE Airplane (
    airplane_id INT PRIMARY KEY,
    airline_id INT,
    model VARCHAR(100),
    capacity INT,
    FOREIGN KEY (airline_id) REFERENCES Airline(airline_id)
);

CREATE TABLE Flight (
    flight_id INT PRIMARY KEY,
    airplane_id INT,
    departure_date DATE,
    departure_time TIME,
    origin VARCHAR(100),
    destination VARCHAR(100),
    FOREIGN KEY (airplane_id) REFERENCES Airplane(airplane_id)
);
CREATE TABLE students (
    student_id DECIMAL(10,0) PRIMARY KEY,
    last_name VARCHAR(40),
    first_name VARCHAR(40),
    email VARCHAR(100),
    phone DECIMAL(20,0)
);
CREATE TABLE registrations (
    reg_id DECIMAL(10,0) PRIMARY KEY,
    reg_year DECIMAL(10,0),
    reg_date DATE,
    student_id DECIMAL(10,0),
    section_id DECIMAL(10,0),
    midterm_grade VARCHAR(10),
    fullterm_grade VARCHAR(10)
);
CREATE TABLE section (
    section_id DECIMAL(10,0) PRIMARY KEY,
    course_id DECIMAL(10,0),
    schedule_id DECIMAL(10,0),
    instructor_id DECIMAL(10,0),
    room VARCHAR(20)
);
CREATE TABLE CabinCrew (
    cabincrew_id DECIMAL(10,0) PRIMARY KEY,
    flight_id DECIMAL(10,0),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    contact VARCHAR(50)
);
CREATE TABLE Flight1 (
    flight_id DECIMAL(10,0) PRIMARY KEY,
    airplane_id DECIMAL(10,0),
    departure_date DATE,
    departure_time TIME,
    arrival_date DATE,
    arrival_time TIME,
    from_to VARCHAR(100)
);
INSERT INTO CabinCrew VALUES
(1,101,'Arun','Kumar','9876543210'),
(2,102,'Joe','Allwin','9876543211'),
(3,111,'Aadhi','Raj','9876543212'),
(4,121,'Anitha','Priya','9876543213'),
(5,102,'Kiran','Mohan','9876543214');
INSERT INTO Flight1 VALUES
(101,1001,'2024-06-10','08:00:00','2024-06-10','12:00:00','Chennai-Singapore'),
(102,1002,'2024-06-11','09:00:00','2024-06-11','13:00:00','Delhi-Dubai'),
(111,1003,'2024-06-12','10:00:00','2024-06-12','14:00:00','Mumbai-Singapore'),
(121,1004,'2024-06-13','11:00:00','2024-06-13','15:00:00','Bangalore-London');
INSERT INTO staff VALUES
(1,'Joe','Allwin','Manager',65000),
(2,'Hareesh','Kumar','Developer',55000),
(3,'Kelwin','Cyril','Tester',45000),
(4,'Antony','Raj','Team Lead',75000),
(5,'Aadhi','Koothi','Intern',25000);
INSERT INTO transaction VALUES
(101,1001,'2024-01-10',15000,'Debit'),
(102,1002,'2024-01-12',8000,'Credit'),
(103,1003,'2024-01-15',25000,'Debit'),
(104,1004,'2024-01-18',4500,'Debit'),
(105,1005,'2024-01-20',12000,'Credit'),
(106,1006,'2024-01-22',30000,'Debit'),
(107,1007,'2024-01-25',7000,'Debit');

INSERT INTO customer VALUES
(101,'Joe Allwin',98732691,'joeallwin4247@gmail.com'),
(102,'Aadhikoothi',98732692,'aadhi@gmail.com');

INSERT INTO customer1 VALUES
(1,'Joe','Allwin','98732691','joe@gmail.com'),
(2,'Aadhi','Koothi','98732692','aadhi@gmail.com'),
(3,'Kiran','Raj','98732693','kiran@gmail.com');

INSERT INTO account_type VALUES
(1,'Savings'),
(2,'Current'),
(3,'Salary');

INSERT INTO branch VALUES
(101,'Main Branch','Chennai','044123456'),
(102,'City Branch','Trichy','043112345');

INSERT INTO account VALUES
(1001,1,101,1,50000),
(1002,2,102,2,25000),
(1003,3,101,3,40000);

INSERT INTO employee_info VALUES
('E101','Joe Allwin','D01','2022-06-15','2003-01-10',3,'A'),
('E102','Hareesh','D02','2021-08-20','2001-05-18',4,'B'),
('E103','Kelwin','D01','2020-03-12','1999-11-25',6,'A'),
('E104','Antony','D03','2023-01-05','2002-07-30',2,'C');

INSERT INTO dept_info VALUES
('D01','Development'),
('D02','Testing'),
('D03','HR');

INSERT INTO employee_category VALUES
('A',12,10,15),
('B',10,8,12),
('C',8,6,10);

INSERT INTO salary_info VALUES
('A',8000,1000,1200,1500,500,300,500,200,100),
('B',6000,800,1000,1200,400,250,400,150,100),
('C',4500,500,700,800,300,200,300,100,50);
INSERT INTO student1 VALUES
(1,'Allwin','Joe','joe@gmail.com',9876543210),
(2,'Hareesh','Antony','hareesh@gmail.com',9876543211),
(3,'Kelwin','Cyril','kelwin@gmail.com',9876543212);

INSERT INTO course VALUES
(101,'Database Systems','Core',1),
(102,'Java Programming','Core',1),
(103,'Web Development','Elective',1);

INSERT INTO department VALUES
(1,'Computer Science'),
(2,'Information Technology');

INSERT INTO instructor VALUES
(201,'Kumar','Raj','Full Time',1),
(202,'Prakash','Arun','Part Time',2);

INSERT INTO schedule VALUES
(301,'Wednesday','09:00:00','11:00:00'),
(302,'Monday','10:00:00','12:00:00'),
(303,'Wednesday','02:00:00','04:00:00');

INSERT INTO section VALUES
(401,101,301,201,'Lab-A'),
(402,102,302,202,'Lab-B'),
(403,103,303,201,'Lab-C');

INSERT INTO registration VALUES
(501,2025,'2025-01-10',1,401,'A','A'),
(502,2025,'2025-01-10',2,402,'B','A'),
(503,2025,'2025-01-10',3,403,'A','A');

INSERT INTO Airline VALUES
(12,"AirIndia","India"),
(13,"AmericanFlights","America"),
(14,"Emirates","India");

INSERT INTO Airplane VALUES
(1000021,33,'PlaneMOdel',150),
(1000312,334,'JetModel',10);

INSERT INTO Flight VALUES
(1001,101,'2024-06-10','08:30:00','Chennai','Singapore'),
(1002,101,'2024-06-11','10:15:00','Mumbai','Singapore'),
(1003,102,'2024-06-12','14:45:00','Delhi','Singapore'),
(1004,103,'2024-06-13','09:00:00','Chennai','Dubai'),
(1005,102,'2024-06-14','18:20:00','Bangalore','Singapore');

INSERT INTO students VALUES
(101,'Allwin','Joe','joe@gmail.com',9876543210),
(102,'Raj','Kiran','kiran@gmail.com',9876543211),
(103,'Kumar','Antony','antony@gmail.com',9876543212),
(104,'Hareesh','Mohan','hareesh@gmail.com',9876543213);
INSERT INTO registrations VALUES
(1,2012,'2012-01-15',101,11,'A','A'),
(2,2012,'2012-03-10',102,12,'B','A'),
(3,2013,'2013-02-20',103,11,'A','A'),
(4,2012,'2012-06-18',104,13,'B','B');

INSERT INTO section VALUES
(11,1001,201,301,'A101'),
(12,1002,202,302,'B201'),
(13,1003,203,303,'C301');
SELECT * FROM transaction;
SELECT * FROM customer;
SELECT * FROM customer1;
SELECT * FROM account_type;
SELECT * FROM branch;
SELECT * FROM account;
SELECT * FROM employee_info;
SELECT * FROM dept_info;
SELECT * FROM employee_category;
SELECT * FROM salary_info;
SELECT * FROM staff;
SELECT * FROM Airline;
SELECT * FROM Airplane;
SELECT * FROM Flight;
-- Question 1

SELECT
    t.Transaction_ID,
    t.Amount,
    t.Transaction_Type
FROM transaction t
WHERE t.Transaction_Type = 'Debit'
AND t.Amount > 10000
AND t.Amount < 50000;

-- Question 2

SELECT
    c.First_Name,
    c.Contact,
    a.Balance
FROM customer1 c
INNER JOIN account a
    ON c.Customer_ID = a.Customer_ID
INNER JOIN account_type at
    ON a.Account_Type_ID = at.Account_Type_ID
WHERE at.Account_Type_Name LIKE 'Sa%'
ORDER BY c.First_Name;

-- Question 3

SELECT
    e.EMPID,
    e.EMPNAME,
    s.BASIC,
    (
        s.BASIC +
        s.TRAVELLING_ALLOWANCE +
        s.DEARNESS_ALLOWANCE +
        s.HOUSE_RENT_ALLOWANCE +
        s.LOCATION_ALLOWANCE +
        s.MEDICAL_ALLOWANCE - s.PF -
        s.PROFESSIONAL_TAX - s.INSURANCE
    ) AS NETPAY
FROM employee_info e
INNER JOIN salary_info s
ON e.EMPLOYEE_CATEGORY = s.EMPLOYEE_CATEGORY
WHERE s.BASIC > 5000;

-- Combined Employee Report

SELECT
    e.EMPID,
    e.EMPNAME,
    d.DEPTNAME,
    e.YRS_OF_EXP,
    s.BASIC,
    (
        s.BASIC +
        s.TRAVELLING_ALLOWANCE +
        s.DEARNESS_ALLOWANCE +
        s.HOUSE_RENT_ALLOWANCE +
        s.LOCATION_ALLOWANCE +
        s.MEDICAL_ALLOWANCE - s.PF -
        s.PROFESSIONAL_TAX - s.INSURANCE
    ) AS NETPAY
FROM employee_info e
INNER JOIN dept_info d
    ON e.DEPTID = d.DEPTID
INNER JOIN salary_info s
    ON e.EMPLOYEE_CATEGORY = s.EMPLOYEE_CATEGORY;

SELECT
    c.course_id AS 'Course ID',
    c.name AS 'Course Name',
    s.day AS 'Day',
    s.starttime AS 'Start Time'
FROM course c
INNER JOIN section se
    ON c.course_id = se.course_id
INNER JOIN schedule s
    ON se.schedule_id = s.schedule_id
WHERE s.day = 'Wednesday';
INSERT INTO section VALUES
(11,1001,201,301,'A101'),
(12,1002,202,302,'B201'),
(13,1003,203,303,'C301');
SELECT s.last_name AS "last_name"
FROM students s
INNER JOIN registrations r
ON s.student_id = r.student_id
WHERE YEAR(r.reg_date) = 2012;

SELECT
    cabincrew_id AS CabinCrew_ID,
    first_name AS First_Name,
    last_name AS Last_Name,
    contact AS Contact,
    flight_id AS Flight_ID
FROM CabinCrew
WHERE first_name LIKE 'A%'
AND flight_id LIKE '%1';

CREATE DATABASE EventManagement;
USE EventManagement;
DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS Events;
DROP TABLE IF EXISTS Sessions;
DROP TABLE IF EXISTS Registrations;
DROP TABLE IF EXISTS Feedback;
DROP TABLE IF EXISTS Resources;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(100) NOT NULL,
    registration_date DATE NOT NULL
);

CREATE TABLE Events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    city VARCHAR(100) NOT NULL,
    start_date DATETIME NOT NULL,
    end_date DATETIME NOT NULL,
    status ENUM('upcoming','completed','cancelled'),
    organizer_id INT,
    FOREIGN KEY (organizer_id) REFERENCES Users(user_id)
);

CREATE TABLE Sessions (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT,
    title VARCHAR(200) NOT NULL,
    speaker_name VARCHAR(100) NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);

CREATE TABLE Registrations (
    registration_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    event_id INT,
    registration_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);

CREATE TABLE Feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    event_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,
    feedback_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);

CREATE TABLE Resources (
    resource_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT,
    resource_type ENUM('pdf','image','link'),
    resource_url VARCHAR(255) NOT NULL,
    uploaded_at DATETIME NOT NULL,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);
INSERT INTO User VALUES
(1001,'Hareesh','hareesh@gmail.com','Thuraiyur','2024-12-01'),
(1003,'Alice Johnson', 'alice@example.com', 'New York', '2024-12-01'),
(3002,'Bob Smith', 'bob@example.com', 'Los Angeles', '2024-12-05'),
(3003 ,'Charlie Lee' ,'charlie@example.com ','Chicago','2024-12-10'),
(2004 ,'Diana King', 'diana@example.com', 'New York', '2025-01-15'),
(2005 ,'Ethan Hunt' ,'ethan@example.com' ,'Los Angeles' ,'2025-02-01');
INSERT INTO Events VALUES
(1,'Tech Innovators Meetup',
'A meetup for tech enthusiasts.',
'New York',
'2025-06-10 10:00:00',
'2025-06-10 16:00:00',
'upcoming',
1),

(2,'AI & ML Conference',
'Conference on AI and ML advancements.',
'Chicago',
'2025-05-15 09:00:00',
'2025-05-15 17:00:00',
'completed',
3),

(3,'Frontend Development Bootcamp',
'Hands-on training on frontend tech.',
'Los Angeles',
'2025-07-01 10:00:00',
'2025-07-03 16:00:00',
'upcoming',
2);
INSERT INTO Sessions VALUES
(1,1,'Opening Keynote','Dr. Tech',
'2025-06-10 10:00:00',
'2025-06-10 11:00:00'),

(2,1,'Future of Web Dev','Alice Johnson',
'2025-06-10 11:15:00',
'2025-06-10 12:30:00'),

(3,2,'AI in Healthcare','Charlie Lee',
'2025-05-15 09:30:00',
'2025-05-15 11:00:00'),

(4,3,'Intro to HTML5','Bob Smith',
'2025-07-01 10:00:00',
'2025-07-01 12:00:00');
INSERT INTO Registrations VALUES
(1,1,1,'2025-05-01'),
(2,2,1,'2025-05-02'),
(3,3,2,'2025-04-30'),
(4,4,2,'2025-04-28'),
(5,5,3,'2025-06-15');
INSERT INTO Feedback VALUES
(1,3,2,4,'Great insights!','2025-05-16'),
(2,4,2,5,'Very informative.','2025-05-16'),
(3,2,1,3,'Could be better.','2025-06-11');
INSERT INTO Resources VALUES
(1,1,'pdf',
'https://portal.com/resources/tech_meetup_agenda.pdf',
'2025-05-01 10:00:00'),

(2,2,'image',
'https://portal.com/resources/ai_poster.jpg',
'2025-04-20 09:00:00'),

(3,3,'link',
'https://portal.com/resources/html5_docs',
'2025-06-25 15:00:00');

SELECT
    u.user_id,
    u.full_name,
    u.city,

    e.event_id,
    e.title AS event_name,
    e.status,

    s.session_id,
    s.title AS session_title,
    s.speaker_name,

    r.registration_id,
    r.registration_date,

    f.feedback_id,
    f.rating,
    f.comments,

    res.resource_id,
    res.resource_type,
    res.resource_url

SELECT
    u.user_id,
    u.full_name,
    u.city,
    e.event_id,
    e.title,
    e.start_date,
    e.status
FROM Users u
INNER JOIN Registrations r
    ON u.user_id = r.user_id
INNER JOIN Events e
    ON r.event_id = e.event_id
WHERE e.status = 'upcoming'
AND u.city = e.city
ORDER BY e.start_date;



