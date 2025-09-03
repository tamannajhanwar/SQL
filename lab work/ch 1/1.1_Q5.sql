use school_db;

create table students
(id int primary key,
name varchar(20) not null,
age int not null,
class int not null,
grade varchar(5) not null);

insert into students
values(1,'tinku',17,12,'B'),
(2,'minku',17,12,'A'),
(3,'chinku',17,12,'A+'),
(4,'pinku',17,12,'B+'),
(5,'rinku',17,12,'c+');