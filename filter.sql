create table categories (
	category_id serial not null primary key,
	name varchar(64)
);

create table authors (
	author_id serial not null primary key,
	name varchar(64)
);

create table books (
	book_id serial not null primary key,
	price decimal(5, 2),
	name varchar(64),
	category_id int not null references categories (category_id),
	author_id int not null references authors( author_id)
);

create table orders (
	order_id serial not null primary key,
	book_id int not null references books (book_id),
	created_at timestamp default current_timestamp,
);


insert into categories (name) values ('Software Engineering'), ('Electrical Engineering');

insert into authors (name) values ('Ken Thompson');
insert into authors (name) values ('Jonathan Ive');

insert into books (price, name, category_id, author_id) values (65, 'UI Expirience', 1, 2)
;

insert into books (price, name, category_id, author_id) values (80, 'The Definitive Guide Golang', 1, 1)
;

insert into books (price, name, category_id, author_id) values (50, 'Microcontroller basics', 2, 1)
;


select
	b.name,
	b.price,
	a.name as author,
	c.name as category
from books as b
join authors as a on a.author_id = b.author_id
join categories as c on c.category_id = b.category_id
;


update categories set name = 'Elektr Muhandislik' where category_id = 2;