create database qtkd1_session05;
use qtkd1_session05;
create table product(
   product_id char(5) primary key,
   product_name varchar(150) not null unique,
   product_price float not null check(product_price>0),
   product_quantity int not null default(0),
   product_status bit
   );
   create table orders(
   order_id int primary key auto_increment,
   order_created date,
   order_total_amount float not null check(order_total_amount>0),
   order_status int not null check (order_status between 0 and 5)
   );
   create table order_detail(
   order_id int,
   product_id char(5),
   price double not null,
   quantity int not null,
   primary key (order_id,product_id),
   foreign key (order_id) references orders(order_id),
   foreign key (product_id) references product(product_id)
    );
    
    