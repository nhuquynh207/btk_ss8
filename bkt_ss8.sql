create database BookStoreDB;
use BookStoreDB;

create table category (
	category_id int primary key auto_increment,
    category_name varchar(100) not null,
    description varchar(255)
);

create table book (
	book_id int primary key auto_increment,
    title varchar(150) not null,
    status int default 1,
    publish_date date,
    price decimal(10,2),
    category_id int,
    foreign key (category_id) references category(category_id)
);

create table BookOrder (
	order_id int primary key auto_increment,
    customer_name varchar(100) not null,
    book_id int,
    foreign key (book_id) references book(book_id) on delete cascade,
    order_date date default(current_date()),
    delivery_date date
    
);

alter table book 
add author_name VARCHAR(100) NOT NULL;

alter table BookOrder
modify customer_name VARCHAR(200);

alter table BookOrder
ADD CONSTRAINT CHK_DeliveryDate 
CHECK (delivery_date >= order_date);

insert into category(category_name,description) value
('IT & Tech','Sách lập trình'),
('Business','Sách kinh doanh'),
('Novel','Tiểu thuyết');

insert into book(title,status,publish_date,price,category_id,author_name) value
('Clean Code',1,'2020-05-10',500000,1,'Robert C.Martin'),
('Đắc nhân tâm',0,'2018-08-20',150000,2,'Dale Carnegie'),
('JavaScript nâng cao',1,'2026-01-15',350000,1,'Kyle Simpson '),
('Nhà Giả Kim',0,'2015-11-25',120000,3,'Paulo Coelho');

insert into BookOrder(customer_name ,book_id,order_date,delivery_date) value
('Nguyen Hai Nam',1,'2025-01-10','2025-01-15'),
('Tran Bao Ngoc',3,'2025-02-05','2025-02-10'),
('Le Hoang Yen',4,'2025-03-12',NULL);

update book
set price = +50000
where category_id = (
	select category_id
	from category
	where category_id = 1
);

set SQL_SAFE_UPDATES = 0;

update BookOrder
set delivery_date =  '2025-12-31'
where delivery_date = null;

-- Xóa dữ liệu
delete from BookOrder
where delivery_date < '2025-02-01';


-- truy vấn dữ liệu
select title,author_name,
case status
	when status = 1 then 'Còn hàng'
   -- when status = 0 then 'Hết hàng'
    else 'Hết hàng'
    end as 'check_status'
from book;

SELECT 
    UPPER(title) AS book_title_uppercase,
    YEAR(NOW()) - YEAR(publish_date) AS year_of_publication
FROM book;


select title,price,category_name
from book b
inner join category c
on b.category_id = c.category_id;

select *
from book
order by price desc
limit 2;

SELECT category_id, COUNT(*) AS total_books
FROM book
GROUP BY category_id
HAVING COUNT(*) >= 2;













