create database Hospital;
use Hospital;
create table Department
(Department_ID int primary key,
Department_Name varchar (50) unique not null);
create table Appointmentṇ
(Appointment_no int primary key);
create table Doctor
(Doctor_ID int primary key,
Doctor_Name varchar(50) unique not null,
Department_ID int,
foreign key (Department_ID) references Department(Department_ID));
create table Patient
(Patient_Name varchar(50) unique not null,
Appointment_no int,
foreign key(Appointment_no) references Appointment(Appointment_no));
insert into Department (Department_ID,Department_Name)
values(01,"Emergency Department"),
(02,"Intensive Care Unit"),
(03,"Outpatient Department"),
(04,"Cardiology"),
(05,"Pediatrics"),
(06,"Orthopedics"),
(07,"Obstetrics and Gynecology"),
(08,"Neurology"),
(09,"Oncology"),
(10,"Radiology");
select*from Department;
insert into Appointment(Appointment_no)
values(1001),
(1002),
(1003),
(1004),
(1005),
(1006),
(1007),
(1008),
(1009),
(1010);
select*from Appointment;
insert into Doctor(Doctor_ID,Doctor_Name,Department_ID)
values(1,"Astha",01),
(2,"Meera",02),
(3,"Govind",03),
(4,"Atharva",04),
(5,"Lavanya",05),
(6,"Sahane",06),
(7,"Nitya",07),
(8,"Rahul",08),
(9,"Tanaya",09),
(10,"Ayan",10);
select*from Doctor;
insert into Patient(Patient_Name,Appointment_no)
values("Surya",1001),
("Ram",1002),
("Ganya",1003),
("Deepak",1004),
("Rajnikant",1005),
("MaheshBabu",1006),
("Arjun",1007),
("Rakesh",1008),
("Umesh",1009),
("Gopal",1010);
select*from Patient;