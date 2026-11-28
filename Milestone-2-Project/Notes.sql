create database Notes;
show databases;
use Notes;
create table Notes(
        id int primary key,
        title varchar(50),
        content text
        );
show tables;
insert into Notes values
(1,'Study plan','This is study plan'),
(2,'Shopping list','Groceries,Clothes,Makeup'),
(3,'Meeting reminder','date xyz time xyz ');
select * from Notes;
use Notes;
drop table Notes;
CREATE TABLE Notes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    content TEXT
);
insert into Notes values
(1,'Study plan','This is study plan'),
(2,'Shopping list','Groceries,Clothes,Makeup'),
(3,'Meeting reminder','date xyz time xyz ');
select * from Notes;
use Notes;
show databases;
use college;
show tables;
select * from students;
        