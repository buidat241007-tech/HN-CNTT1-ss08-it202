create database db_books;
use db_books;

create table Categories(
	category_id int primary key auto_increment not null,
    category_name varchar(100) not null,
    description varchar(255)
);

create table Books(
	book_id int primary key auto_increment not null,
    title varchar(150) not null,
    status int default(1),
    publish_date date,
    price decimal(10,0),
    category_id int,
	status_name varchar(200),
    foreign key (category_id) references Categories(category_id)
);

create table Orders(
	order_id int primary key auto_increment not null,
    customer_name varchar(100) not null,
    book_id int,
    foreign key (book_id) references Books(book_id) on delete cascade,
    order_date date default (current_date),
    delivery_date date
);

insert into Categories(category_name, description)
values
	('IT & Tech', 'Sach Lap Trinh'),
    ('Business', 'Sach Kinh Doanh'),
    ('Novel', 'Tieu Thuyet');

alter table Books
add column author_name varchar(100) not null
after category_id;

insert into Books(title, status, publish_date, price, category_id, author_name)
values
	('Clean Code ', 1, '2020-05-10', 500000, 1, 'Robert C.Martin'),
    ('Dac Nhan Tam', 0, '2018-08-20', 150000, 2, 'Dale Carnrnegie'),
    ('JavaScriptNâng cao', 1, '2023-01-15 ', 1, 'KyKyle Simpson'),
    ('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

insert into Orders(customer_name, book_id, order_date, delivery_date)
values
    ('Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
    ('Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
    ('Le Hoang Yen', 4, '2025-03-12');
update Books
set price = price + 50000
where category_id = 1;

update Orders
set delivery_date = '2025-12-31'
where delivery_date is null;

delete order_date from Orders
where order_date < '2025-02-01';

select *,
case
	when status = 1 then 'con hang'
    when status = 0 then 'het hang' 
end as trang_thai
from Books;

select
    title,
    YEAR(NOW()) - YEAR(publish_date) AS nam_hien_tai
FROM Books
ORDER BY publish_date ASC;

select b.title, b.price, c.category_name from Books as b
inner join Categories as c 
on b.category_id = c.category_id;

select max(price) as gia_sach_cao_nhat from Books
order by price desc limit 2;

select * from Books as b
inner join Categories as c
on b.category_id = c.category_id
group by category_name
having category_id > 2;
select * from Categories;
select * from Books;
select * from Orders;