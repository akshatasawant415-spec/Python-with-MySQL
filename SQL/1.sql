CREATE DATABASE college;
SHOW DATABASES;
USE college;
CREATE TABLE students(
       id INT PRIMARY KEY,
       name varchar(50),
       age INT,
       course varchar(50)
       );
show tables;
describe students;
create table teachers(
       teacher_id int primary key,
       name varchar(50),
       subject varchar(50)
       );
show tables;
insert into students
values(1,'Akshata',20,'MCA');
INSERT INTO students
VALUES (2, 'Rahul', 21, 'BCA');
INSERT INTO students
VALUES (3, 'Priya', 19, 'BSc');
INSERT INTO students
VALUES (4, 'Amit', 22, 'MCA');
INSERT INTO students
VALUES (2, 'Rahul', 21, 'BCA');
select* from students;
insert into teachers
values(101,'Sharma','Mathematics');
insert into teachers
values(102,'Sharma','Physics');
show tables;
describe teachers;
insert into teachers
values(103,'Khan','Chemistry');
select * from teachers;
INSERT INTO students (id, name, age, course)
VALUES (5, 'Neha', 20, 'BCA');
select name from students;
select name, course from students;
select * from students where course ='MCA';
select * from students where age >20;
select * from students where name='Rahul';
select * from students where age=20;
select * from students where course ='MCA'and age=20;
select * from students where course='MCA' or course='BCA';
select * from students where not course='MCA';
select * from students where not course='BCA' and age>20; 
select * from students order by age;
select * from students order by name;
select * from students order by age;
SELECT *
FROM students
ORDER BY age ASC;
select * from students order by age desc;
select * from students order by course ,age;
select * from students where course='MCA' order by age desc;
select * from students limit 1;
select * from students limit 3;
select * from students order by age desc limit 1;
select * from students order by age desc limit 2;
update students set course ='MCA' where id =2;
select * from students;
update students set age=22, course='MBA' where id =3;
delete from students where id=4;
select * from students;
INSERT INTO students
VALUES (10, 'John', 20, 'MCA');
select * from students;
select count(*) from students;
select count(*) from students where course='MCA';
select avg(age) from students ;
select max(age) from students;
select min(age) from students;
select course,count(*) from students group by course ;
use college;
show tables;
SELECT * FROM students;
select course, count(*) from students group by course having count(*) > 2;
select course, avg(age) from students group by course;
select course, avg(age) from students group by course having avg(age) >20;
select course, count(*) from students where age>=20 group by course having count(*) >=2;
drop table teachers;
drop table students;
CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(50),
    subject VARCHAR(50)
);
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    teacher_id INT
);
INSERT INTO teachers VALUES
(101,'Sharma','Physics'),
(102,'Patil','Mathematics'),
(103,'Joshi','Computer Science');
insert into students values
(1,'Akshata',20,101),
(2,'Rahul',21,102),
(3,'Priya',22,103),
(4,'Amit',20,101);
select student_name,teacher_name
from students inner join teachers on students.teacher_id = teachers.teacher_id;
show tables;
describe teachers;
describe students;
select * from students;
select * from teachers;
insert into students
values(5,'Rohan',19,null);
create table courses(
       course_id int primary key,
       course_name varchar(50)
       );
insert into courses values
(1,'MCA'),
(2,'BCA'),
(3,'MBA');
drop table students;
drop table teachers;
INSERT INTO teachers VALUES
(101,'Sharma','Physics'),
(102,'Patil','Math'),
(103,'Joshi','Computer');
show tables
SHOW DATABASES;

USE college;

SELECT DATABASE();
SHOW DATABASES;
use college;
select * from teachers;
CREATE TABLE students(
       id INT PRIMARY KEY,
       name varchar(50),
       age INT,
       course varchar(50)
       );
insert into students values
(1,'Akshata',20,101),
(2,'Rahul',21,102),
(3,'Priya',22,103),
(4,'Amit',20,101);
show tables;
select * from students;
CREATE TABLE employees (

    emp_id INT PRIMARY KEY,

    emp_name VARCHAR(50) NOT NULL,

    email VARCHAR(100) UNIQUE,

    salary INT CHECK(salary > 0),

    department VARCHAR(50) DEFAULT 'HR'

);
insert into employees values
(101,'Rahul','1232gamil.com',1000,'HR');
insert into employees values
(102,'Amit','123@gmail.com',1000,'manager');
insert into employees values
(103,'Atul','1234@gmail.com',1000,'manager');
insert into employees values
(104,'Sumit','12345@gmail.com',1000,'manager');
insert into employees values
(105,'Atul','123411@gmail.com',10,'manager');
select * from students;
use college;
select * from students;
select * from students;
use college;
show tables;
select * from students;
USE college;

UPDATE students SET course = 'MCA' WHERE id = 1;
UPDATE students SET course = 'BCA' WHERE id = 2;
UPDATE students SET course = 'BSc' WHERE id = 3;
UPDATE students SET course = 'MCA' WHERE id = 4;
UPDATE students SET course = 'MCA' WHERE id = 10;

SELECT * FROM students;
use college;
alter table students
modify id int not null auto_increment;
describe students;
use college;
select * from students;
select * from students;
select * from students;
use college;
show tables;
create table user(
    id int primary key auto_increment,
    username varchar(50) not null unique,
    password_hash varchar(255) not null
);
show tables;
describe user;
show tables;
select * from user;
select database();
show tables;
select * from user;
use college;
show tables;
alter table user
add column role varchar(20) default 'user';
describe user;
update user
set role='user'
where username = 'Akshata';
update user
set role ='user'
where username = 'Akshata';
describe user;
select * from user;
update user
set role='admin'
where username = 'Akshata';
select * from user;
use college;
select * from students;



