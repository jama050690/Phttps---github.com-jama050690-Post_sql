create table users (
	user_id serial not null primary key,
	username varchar(32) null,
	firstname varchar(24) not null,
	lastname varchar(24) null,
	created_at timestamptz default current_timestamp
);


create or replace function users_trigger_fn () returns trigger language plpgsql as
$$
	begin

		if new.username is not null and new.lastname is not null  then

			update users set rating = 5 where user_id = new.user_id;

		elsif new.username is not null or new.lastname is not null then

			update users set rating = 3 where user_id = new.user_id;

		end if;

		return null;

	end;
$$;

create trigger users_trigger
after insert on users
for each row execute procedure users_trigger_fn();

drop trigger users_trigger on users;


insert into users (firstname, lastname, username) values ('f', 'l', 'u');

insert into users (firstname, lastname, username) values ('f', 'l', 'u');

select * from users into new where last;

create extension pgcrypto;

select crypt('hello', gen_salt('bf'));


create table users (
	user_id serial not null primary key,
	email varchar(384) not null,
	fname varchar(24) not null,
	lname varchar(24) not null,
	room_number smallint not null
);






























insert into users (email, fname, lname, room_number) values ('a@web.com', 'Aziz', 'Shakirov', 1)
;

insert into users (email, fname, lname, room_number) values ('c@web.com', 'Muhriddin', 'Najmiddinov', 2)
;

insert into users (email, fname, lname, room_number) values ('e@web.com', 'Ali', 'Zairov', 2)
;

create unique index email_idx on users (email);
create unique index email_idx on users (lower(email));

create unique index fullname_uniq_idx on users (fname, lname);

-- create index room_number_idx on users (room_number);
create index room_number_idx on users (room_number);

create index fullname on users ((fname || ' ' || lname));

-- where room_number = 1;

