--create database

create database student_management_and_tracking;
use student_management_and_tracking;

--create table students
--stores the personal details of each student, studentID is an auto-incrementing primary key

create table students (studentID int identity(1,1) primary key,
				       studentFName varchar(500),
					   studentLName varchar(500),
					   studentGender varchar(50),
					   studentAddress varchar (500));

--create table modules
--stores the module details, each module is linked to one student via studentID (FK)

create table modules (moduleName varchar(500) primary key,
					  moduleCode varchar (100),
					  moduleType varchar (200),
					  moduleLecturer varchar(200),
					  studentID int,
					  foreign key (studentID) references students (studentID));

--sample data: students

insert into students(studentFName, studentLName, studentGender, studentAddress)
values ('Angela', 'Ndlovu', 'Female', '28 Peddington road, Protea Glen, Soweto, 1321'),
	   ('Moon', 'Sky', 'Female', '12 Apple Street, Tsakane, Brakpan, 1550'),
	   ('Khaya', 'Bembe', 'Male', '07 Empire road, Ormonde, Johannesburg, 1000'),
	   ('Sihle', 'Smith', 'Male', '45677 Castle street, Duduza, Nigel, 1655'),
	   ('Samantha', 'Valdez', 'Female', '23456 Orange road, Kwa-Thema, Springs, 1976');

--sample data: modules

insert into modules (moduleName, moduleCode, moduleType, moduleLecturer, studentID)
values ('Programming', 'PROG6212', 'Practical', 'E Nedows', 1),
       ('IT Project Management', 'IPMA6212', 'Theory', 'Sizwe M', 2),
	   ('System Analysis and Design', 'SAND6221', 'Theory', 'Andy S', 3),
	   ('Database', 'DATA6222', 'Practical', 'Hope Zulu', 4),
	   ('Human Computer Interaction', 'HCIN6222', 'Practical', 'John  Green', 5);

--view all the inserted records to verify the data

select * from students;
select * from modules;

--not null constraints on students
--prevent blank/null values in these columns

alter table students 
alter column studentFName varchar(500) not null;

alter table students 
alter column studentLName varchar(500) not null;

alter table students 
alter column studentGender varchar(50) not null;

alter table students 
alter column studentAddress varchar(500) not null;

--re-check modules table after the alterations

select * from students;

--not null constraints on modules

alter table modules
alter column moduleCode varchar(100) not null;

alter table modules
alter column moduleType varchar(200) not null;

alter table modules
alter column moduleLecturer varchar(200) not null;
 
--re-check modules table after the alterations

select * from modules;

--drop the primary key on modules

alter table modules
drop constraint [PK__modules__77A2BB45522A05DE];

--make moduleType nullable again (was set to not null above)

alter table modules
alter column moduleType varchar(200) null;

--add column: moduleTextbook
--new column with a default value of 0
alter table modules
add moduleTextbook varchar(255) not null default 0;

--create a view: student_modules
--joins students and modules to show each student's name, module and moduleLecturer

create view student_modules as
select s.studentFName, s.studentLName, m.moduleCode, m.moduleLecturer
from students s 
inner join modules m
on s.studentID = m.studentID;

select * from student_modules;

--get student modules by using the studentID
create PROCEDURE sp_GetStudentModules
    @StudentID INT
AS
BEGIN
    

    select
        s.studentID,
        s.studentFName,
        s.studentLName,
        m.moduleName,
        m.moduleCode,
        m.moduleType,
        m.moduleLecturer
    from students s
    inner join modules m ON s.studentID = m.studentID
    where s.studentID = @StudentID;
END;

EXEC sp_GetStudentModules @StudentID = 1;

--filter to students taking practical-type modules

select 
    s.studentFName,
    s.studentLName,
    m.moduleName,
    m.moduleType
from students s
inner join modules m
    on s.studentID = m.studentID
where m.moduleType = 'Practical';

--search for student by surname
select *
from students
where studentLName like 'N%';



