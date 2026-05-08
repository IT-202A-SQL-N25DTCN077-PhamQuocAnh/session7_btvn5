create database price_difference_management_db;

use price_difference_management_db;

create table courses(
	id int primary key auto_increment,
    title varchar(100) not null,
    price decimal(18,2) not null check (price > 0) 
);

select
 title,
 price,
 (
 select avg (price) from courses
 )
 from courses;