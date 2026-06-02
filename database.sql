-- a	1
-- b	2
-- c	3
-- d	4
-- e	5
-- f	6
-- g	7
-- h	8


create table letters (
	id serial not null primary key,
	l varchar(1) not null
);

insert into letters(l) values ('a'), ('b'), ('c'), ('d'), ('e'), ('f'), ('g'), ('h');

select * from letters as l1 where (

	select count(l2.id) % 2 != 0
	from letters as l2
	where l2.id < l1.id
);



select
	*
from
	letters
where
	id in (1, 2, 3, 4)
;


1
	*0
3
	*1
4
	*2
6
	*3
5
	*4
7
	*5
8
	*6


select
	*
from
	elements as e
where
	length(e.name) > 5
;

select
	*
from
	elements as e
where
	(
		select sum(e2.salary) >= 300
		from elements as e2
		where e2.id < e.id
	)
;





create table components (
	component_id serial not null primary key,
	name varchar(32) not null
);

commment on table components is 'Xom ashyolar';

create table categories (
	category_id serial not null primary key,
	name varchar(64) not null
);

comment on table categories is 'Kategoriyalar';

create table types (
	type_id serial not null primary key,
	name varchar(24) not null
);

comment on table types is 'Maxsulot turlari';

create table type_register (
	type_register_id serial not null primary key,
	category_id int not null references categories(category_id),
	type_id int not null references types(type_id)
);

comment on table type_register is 'Qaysi kategoriyada qanday turdagi maxsulotlar borligi';

create table tables (
	table_id serial not null primary key,
	number int2 not null
);

commment on table tables is 'Stollar';

create table products (
	product_id serial not null primary key,
	name varchar(64) not null,
	price decimal(16, 2) not null,
	type_register_id int not null references type_register(type_register_id)
);

commment on table products is 'Tayyor maxsulotlar';

create table ingredients (
	ingredient_id serial not null primary key,
	product_id int not null references products(product_id),
	component_id int not null references components(component_id),
	weight int2 not null
);

commment on table ingredients is 'Retseptlar';

create table orders (
	order_id serial not null primary key,
	table_id int not null references tables(table_id),
	created_at timestamp with time zone default current_timestamp,
	closed_at timestamp with time zone default null
);

commment on table orders is 'Buyurtmalar';

create table order_details (
	order_detail_id serial not null primary key,
	quantity int2 default 1,
	order_id int not null references orders (order_id),
	product_id int not null references products(product_id)
);

commment on table orders is 'Buyurtma tafsilotlari';
