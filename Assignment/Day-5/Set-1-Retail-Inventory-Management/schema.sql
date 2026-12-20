-- Write the MySQL script that creates the schema with InnoDB tables, primary keys, foreign keys, UNIQUE, CHECK (quantity >= 0), DEFAULT and referential actions (ON DELETE RESTRICT / ON UPDATE CASCADE).
create database if not exists retail_inventory
character set utf8mb4
collate utf8mb4_0900_ai_ci;

use retail_inventory;

drop table if exists inventory;
drop table if exists products;
drop table if exists warehouses;
drop table if exists categories;
drop table if exists suppliers;

create table suppliers (
    supplier_id int auto_increment primary key,
    supplier_name varchar(100) not null,
    supplier_phone varchar(20) not null unique
) engine = innodb;

create table categories (
    category_id int auto_increment primary key,
    category_name varchar(80) not null unique
) engine = innodb;

create table warehouses (
    warehouse_id int auto_increment primary key,
    warehouse_name varchar(100) not null unique
) engine = innodb;

create table products (
    sku varchar(20) primary key,
    product_name varchar(120) not null,
    category_id int not null,
    supplier_id int not null,

    foreign key (category_id) references categories(category_id)
        on delete restrict on update cascade,

    foreign key (supplier_id) references suppliers(supplier_id)
        on delete restrict on update cascade
) engine = innodb;

create table inventory (
    sku varchar(20) not null,
    warehouse_id int not null,
    quantity int not null default 0,
    reorder_level int not null default 5,

    primary key (sku, warehouse_id),
    check (quantity >= 0),
    check (reorder_level >= 0),

    foreign key (sku) references products(sku)
        on delete restrict on update cascade,

    foreign key (warehouse_id) references warehouses(warehouse_id)
        on delete restrict on update cascade
) engine = innodb;

show tables;

show create table inventory;
