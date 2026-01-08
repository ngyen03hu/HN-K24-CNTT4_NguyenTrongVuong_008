drop database hackthon; 
create database hackthon; 
use hackthon; 

create table Department (
department_id	VARCHAR(10)Primary Key,
department_name	VARCHAR(100)UNIQUE,
location VARCHAR(255)
);
create table Employee (
employee_id	VARCHAR(10)Primary Key,
full_name	VARCHAR(100),
email	VARCHAR(100)UNIQUE,
phone_number	VARCHAR(15)UNIQUE,
hire_date	DATE,
department_id	VARCHAR(10)
);

create table Project (
 project_id	INT Primary Key  AUTO_INCREMENT,
project_name	VARCHAR(150),
budget	DECIMAL(15, 2),
status	VARCHAR(50)  
);

create table Assignment (
 assignment_id	INT Primary Key AUTO_INCREMENT,
employee_id	VARCHAR(10),
project_id	INT,
role	VARCHAR(50),
bonus_amount	DECIMAL(10, 2)
);



insert into customers (department_id,department_name,location) values 
('D001','Information Technology','Floor 4', 'Building A'),
('D002','Human Resources','Floor 2',' Building B'),
('D003','Finance & Accounting','Floor 3',' Building A'),
('D004','Marketing & Sales','Floor 5',' Building C'),
('D005','Research & Development','Floor 6',' Building D');

insert into customers (employee_id,full_name,email,phone_number,hire_date,department_id) values
('E001','Nguyen Minh Anh','anh.nm@company.com','0912345678','2022-01-15','D001'),
('E002','Tran Thi Thanh','thanh.tt@company.com','0923456789','2021-05-20','D002'),
('E003','Pham Hoang Nam','nam.ph@company.com','0934567890','2023-03-10','D001'),
('E004','Le Thu Thao','thao.lt@company.com','0945678901','2020-11-25','D003'),
('E005','Vu Duc Cuong','cuong.vd@company.com','0956789012','2024-02-01','D005');


insert into customers (project_idproject_name,budget,status) values
('1','ERP System Upgrade','500000.00','Active'),
('2','Mobile App Launch','250000.00','Pending'),
('3','Annual Financial Audit','100000.00','Completed'),
('4','Market Expansion Asia','800000.00','Active'),
('5','AI Research Pilot','150000.00','Pending');

insert into customers (assignment_id,employee_id,project_id,role,bonus_amount)values
('1','E001','1','Manager','2000.00'),
('2','E003','1','Developer','1700.00'),
('3','E002','4','Developer','1500.00'),
('4','E004','3','Tester','1200.00'),
('5','E005','5','Tester','1000.00');

