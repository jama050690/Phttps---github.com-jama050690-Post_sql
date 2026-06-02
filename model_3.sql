create table users (
	user_id serial not null primary key,
	name character varying(32) not null
);

create table movies (
	movie_id serial not null primary key,
	name character varying(128) not null
);

create table favourites (
	favourite_id serial not null primary key,
	user_id int not null references users (user_id),
	movie_id int not null references movies (movie_id)
);

comment on table users is 'Foydalanuvchilar';
comment on table movies is 'Filmlar';
comment on table favourites is 'Sevimli Filmlar';

insert into users (name) values ('Husniddin'), ('Farrux'), ('Abdulloh');
insert into movies (name) values ('Qog''oz Bino'), ('Gari Potr'), ('Abdullajon');


insert into favourites(user_id, movie_id) values (1, 2), (2, 1), (2, 2), (3, 2);





















select
	f.favourite_id,
	f.user_id,
	m.name as movie
from favourites as f
natural join movies as m
;

select
	f.user_id,
	u.name as user,
	count(m.name) as movies_count,
	array_agg(m.name) as movies
from favourites as f
natural join users as u
join movies as m on m.movie_id = f.movie_id
group by f.user_id, u.name
order by movies_count desc, u.name desc
;

favourite_id 	| user_id |   user    
--------------+---------+-----------
            1 	|       1 | Husniddin
            2 	|       2 | Farrux
            3 	|       2 | Farrux
            4 	|       3 | Abdulloh


favourite_id 		| user_id |   user    
--------------+---------+-----------
            1 		|       1 | Husniddin
            4 		|       3 | Abdulloh
            2, 3 	|       2 | Farrux
