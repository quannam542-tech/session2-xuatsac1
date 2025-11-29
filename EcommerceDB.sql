create Schema sales ;
set search_path to sales;
create table Customers (
                customer_id serial primary key,
                first_name varchar(50) not null,
                last_name varchar(50) not null,
                email varchar(50) unique not null,
                phone varchar(11)

);
create table Products (
                          product_id serial primary key,
                          product_name varchar(100) not null,
                          price numeric(10,2) not null,
                          stock_quantity bigint not null
);
create table Orders (
                        order_id serial primary key,
                        customer_id int not null,
                        order_date date not null

);
create table OrderItems (
                            order_item_id serial primary key,
                            order_id int not null,
                            product_id int not null,
                            quantity int not null
);
alter table Orders add constraint fk_customer foreign  key (customer_id) references Customers(Customer_id);
alter table OrderItems add constraint fk_order foreign key (order_id) references Orders(order_id);
alter table OrderItems add constraint fk_product foreign key (product_id) references Products(product_id);
alter table OrderItems add constraint  ck_quantity check(quantity >=1);