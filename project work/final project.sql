create database sql_final_project;

use sql_final_project;

-- create and insert into table students 
create table students
(studentID int primary key,
FirstName varchar(10) not null,
LastName varchar(10) not null,
Email varchar(50) not null,
BirthDate date not null,
EnrollmentDate date not null);

insert into students
values(1, 'Aarav', 'Sharma', 'aarav.sharma@example.com', '2003-04-15', '2021-08-01'),
(2, 'Priya', 'Verma', 'priya.verma@example.com', '2002-12-20', '2021-08-01'),
(3, 'Rohan', 'Kapoor', 'rohan.kapoor@example.com', '2004-02-10', '2022-07-15'),
(4, 'Neha', 'Singh', 'neha.singh@example.com', '2003-09-05', '2022-07-15'),
(5, 'Kabir', 'Gupta', 'kabir.gupta@example.com', '2001-11-25', '2020-06-10');
 
--create and insert into table courses
create table courses
(courseID int primary key,
CourseName varchar(30) not null,
departmentID int not null,
credits int not null);

insert into courses
values(101, 'Comp Sci Basics', 1, 4),
(102, 'Data Structures', 1, 3),
(103, 'Microeconomics', 2, 3),
(104, 'Organic Chem', 3, 4),
(105, 'World History', 4, 3);

--create and insert into table instructors
create table instructors
(instructorID int primary key,
FirstName varchar(10) not null,
LastName varchar(10) not null,
Email varchar(50) not null,
departmentID int not null);

insert into instructors
values(1, 'Raj', 'Mehta', 'raj.mehta@example.com', 1),
(2, 'Anita', 'Kapoor', 'anita.kapoor@example.com', 2),
(3, 'Vikram', 'Singh', 'vikram.singh@example.com', 3),
(4, 'Sneha', 'Sharma', 'sneha.sharma@example.com', 4),
(5, 'Kunal', 'Patel', 'kunal.patel@example.com', 1);

--create and insert into table enrollments
create table enrollments
(enrollmentID int primary key,
studentID int not null,
courseID int not null,
EnrollmentDate date not null);

insert into enrollments
values(1, 1, 101, '2021-08-05'),
(2, 2, 101, '2021-08-06'),
(3, 3, 102, '2022-07-20'),
(4, 4, 103, '2022-07-22'),
(5, 5, 104, '2020-06-15'),
(6, 1, 105, '2021-08-07'),
(7, 2, 102, '2021-08-08'),
(8, 3, 103, '2022-07-23'),
(9, 4, 104, '2022-07-24'),
(10, 5, 105, '2020-06-16');

--create and insert into table departments
create table departents
(departmentID int primary key,
DepartmentName varchar(30) not null);

insert into departents
values(1, 'Computer Science'),
(2, 'Economics'),
(3, 'Chemistry'),
(4, 'History');

--        Query 1  
--CRUD on students table
insert into students
values(6,'akshvi','sharma','akshvi@gmail.com','2001-11-25','2020-06-10');
select FirstName,LastName,studentID from students;
update students set FirstName='riya' where studentID=2;
delete from students where studentID=6;

--CRUD on courses
insert into courses
values(106,'organic chem',3,4);
select * from courses where departmentID=1;
update courses set credits=4 where departmentID=2; 
delete from courses where courseID=106;

--CRUD on instructors
insert into instructors
values(6,'riys','singh','riya@gmail.com',3);
select * from instructors where departmentID=3;
update instructors set FirstName='Mehul' where instructorID=5;
delete from instructors where instructorID=6;

--CRUD on enrollments
insert into enrollments
values(11,3,104,'2021-08-08');
select * from enrollments where courseID =102;
update enrollments set courseID=103 where enrollmentID=11;
delete from enrollments where enrollmentID=11;

--CRUD on departents
insert into departents
values(5,'maths');
select DepartmentName,departmentID from departents;
update departents set DepartmentName='mathematics' where departmentID=5;
delete from departents where departmentID=5;

--Query 2
select * from students where EnrollmentDate>'2022-01-01';

--Query 3
select * from courses 
where departmentID=(select departmentID from departents
where DepartmentName ='Computer Science');

--Query 4
select courseID,count(studentID) from enrollments
group by courseID
having count(studentID);

--Query 5
--Query 6
--Query 7
select avg(credits) from courses group by CourseName;

--Query 8
alter table instructors add column (salary int not null);
update instructors set salary =10000 where instructorID =1;
update instructors set salary =15000 where instructorID =2;
update instructors set salary =9000 where instructorID =3;
update instructors set salary =10000 where instructorID =4;
update instructors set salary =11000 where instructorID =5;

select max(salary) from instructors where departmentID=1;

--Query 9
--Query 10
SELECT * from students
inner join
enrollments on students.studentID = enrollments.studentID
inner join
courses on enrollments.courseID=courses.courseID;

--Query 11
SELECT * from students
left join
enrollments on students.studentID = enrollments.studentID
left join
courses on enrollments.courseID=courses.courseID;

--Query 12
--Query 13
select year(EnrollmentDate) from students;

--Query 14
select concat(FirstName , LastName) from instructors;

--Query 15
--Query 16
select * ,case
when EnrollmentDate<'2021-12-31' then 'senior'
else 'junior'
end as label
from students;