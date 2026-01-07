create database ss08_miniProject;
use ss08_miniProject;
drop table if exists order_items;
drop table if exists orders;
drop table if exists products;
drop table if exists categories;
drop table if exists customers;
create table customers(
	customer_id int primary key auto_increment,
    customer_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(100) not null unique
);

create table categories(
	category_id int primary key auto_increment,
    category_name varchar(255) not null unique
);

create table products(
	product_id int primary key auto_increment,
    product_name varchar(255) not null unique,
    price decimal(10,2) check(price > 0) not null,
    category_id int not null,
    foreign key(category_id) references categories(category_id)
);

create table orders(
	order_id int primary key auto_increment,
    customer_id int not null,
    foreign key(customer_id) references customers(customer_id),
    order_date datetime default current_timestamp,
    status enum('Pending', 'Completed', 'Cancell') default 'Pending'
);

create table order_items(
	order_item_id int primary key auto_increment,
    order_id int,
    foreign key(order_id) references orders(order_id),
    product_id int,
    foreign key(product_id) references products(product_id),
    quantity int not null check(quantity > 0)
);
insert into customers(customer_name, phone, email)
values('Nguyễn Văn A', 'a@gmail.com', '0901234567'),
('Trần Thị B', 'b@gmail.com', '0912345678'),
('Lê Văn C', '0923456789', 'c@gmail.com'),
('Phạm Thị D', '0934567890', 'd@gmail.com'),
('Hoàng Văn E', '0945678901', 'e@gmail.com'),
('Ngô Thị F', '0956789012', 'f@gmail.com'),
('Vũ Văn G', '0967890123', 'g@gmail.com');

insert into categories(category_name)
values('Điện thoại'),
('Laptop'),
('Tablet'),
('Phụ kiện');

insert into products(product_name, price, category_id)
values('iphone 15', '25000000', 1),
('MacBook Air M2', '28000000', 2),
('iPad Pro M2', 32000000, 3),
('Samsung Galaxy Tab S9', 21000000, 3),
('AirPods Pro', 5500000, 4),
('Magic Mouse', 2500000, 4),
('Dell XPS 13', 30000000, 2),
('Samsung Galaxy S24', 23000000, 1),
('Lenovo ThinkPad X1', 35000000, 2);

insert into orders(customer_id, status)
values(1, 'Completed'),
(1, 'Completed'),
(2, 'Pending'),
(3, 'Completed'),
(4, 'Pending'),
(5, 'Completed'),
(6, 'Completed'),
(7, 'Completed');

insert into order_items(order_id, product_id, quantity)
values(1, 1, 1),
(1, 3, 1),
(2, 2, 1),
(2, 6, 2),
(3, 4, 1),
(4, 5, 3),
(4, 7, 1);
-- phần a
select * from categories;

select * from orders

where status = 'Completed';

select product_name, price
from products
order by price desc;

select product_name, price
from products
order by price desc
limit 5 offset 2;
-- phần b
select p.product_name, p.price, c.category_name
from products p join categories c on p.category_id = c.category_id;

select o.order_id, o.order_date, c.customer_name, o.status
from orders o join customers c on o.customer_id = c.customer_id;

select order_id, sum(quantity) as total_quantity
from order_items
group by order_id;

select c.customer_name, count(o.order_id) as total_order
from customers c left join orders o on c.customer_id = o.customer_id
group by c.customer_id;

select customer_id, count(order_id) as total_order
from orders group by customer_id
having count(order_id) >= 2;

select c.category_name, avg(p.price) as avg_price, min(p.price) as min_price, max(p.price) as max_price
from products p join categories c on p.category_id = c.category_id
group by c.category_name;
-- phần c
select * from products
where price > (select avg(price) from products);

select * from customers
where customer_id in(select distinct customer_id from orders);

