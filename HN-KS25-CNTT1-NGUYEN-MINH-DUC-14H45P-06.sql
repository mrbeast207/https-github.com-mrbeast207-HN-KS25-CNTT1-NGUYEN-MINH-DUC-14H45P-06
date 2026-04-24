create database rk;
use rk;
create table Users (
user_id varchar(5) primary key ,
full_name varchar(100) not null,
email VARCHAR(100) not null unique,
phone VARCHAR(15)  not null unique
);
create table Categories(
category_id VARCHAR(5) primary key ,
category_name VARCHAR(100) not null unique
);
create table Books (
book_id VARCHAR(5) primary key ,
title VARCHAR(100) not null unique,
category_id VARCHAR(5) not null,
price DECIMAL(10, 2) not null,
stock int,
foreign key (category_id) references Categories(category_id)
);
create table Borrows(
borrow_id int primary key auto_increment,
user_id VARCHAR(5) not null,
book_id VARCHAR(5) not null,
status VARCHAR(20) ,
borrow_date DATE not null,
foreign key (user_id) references Users(user_id),
foreign key (book_id) references Books(book_id)
);
insert into Users (user_id,full_name,email,phone)
values ('U01','Nguyễn Văn An','a@m.com','0912345678' ),
		('U02','Trần Thị Bích','b@m.com','0923456789' ),
        ('U03','Lê Hoàng Minh','mi@m.com','0934567890' ),
        ('U04','Phạm Thu Hà','h@m.com','0945678901' ),
        ('U05','Võ Quốc Huy','hu@gmail.com','0956789012' );
insert into Categories(category_id,category_name) 
values ('C01','IT'),
		('C02','Literature'),
        ('C03','Science'),
        ('C04','History ');
insert into Books(book_id,title,category_id,price,stock)
values ('B01','Clean Code', 'C01', 250000.00 ,10),
		('B02','Design Pattern', 'C01', 300000.00 ,5),
        ('B03','Tat Den', 'C02', 50000.00 ,20),
        ('B04','Universe', 'C03', 150000.00 ,8),
        ('B05','Sapiens', 'C04', 200000.00 ,15);
insert into Borrows(borrow_id,user_id,book_id,status,borrow_date)
values(1,'U01','B01','Borrowing','2025-10-01'),
	   (2,'U02','B03','Returned','2025-10-02'),
       (3,'U01','B02','Returned','2025-10-03'),
       (4,'U04','B05','Lost','2025-10-04'),
       (5,'U05','B01','Borrowing','2025-10-05');
-- 3 
update Books
set stock = stock + 10 , price = price * 1.1
where title = 'Sapiens';
-- 4 
update Users 
set phone = '0999999999'
where user_id = 'U03';
-- 5 
delete from Borrows
where status = 'Returned' and borrow_date < '2025-10-03';
-- 6 
select  book_id, title, price from Books
where price between 100000 and 250000 and stock > 0;
-- 7 
select full_name,email from Users
where full_name like 'Nguyen%';
-- 8
select borrow_id,user_id,borrow_date from Borrows
order by borrow_date desc;
-- 9
select * from Books
order by price desc
limit 3;
-- 10
select title,stock from Books
limit 2 offset 2;
-- 11
select borrow_id,u.full_name,b.title,borrow_date from Borrows as br
join Users as u
on u.user_id = br.user_id
join Books as b
on b.book_id = br.book_id
where status = 'Borrowing';
-- 12  
select * from Categories as c
left join Books as b 
on c.category_id = b.category_id;
-- 13 
select status , count(status) as Total_Borrows from Borrows
group by status;
-- 14 
select full_name ,count(u.user_id) as tong_muon from Users as u
join Borrows as b
on b.user_id = u.user_id
group by full_name
having tong_muon > 2;
-- 15 
select book_id, title, price from Books
where price > (select avg(price) from Books);
-- 16 
select full_name , phone  from Users as u
join Borrows as br
on u.user_id = br.user_id
join Books as b
on b.book_id = br.book_id
where title = 'Clean Code'
