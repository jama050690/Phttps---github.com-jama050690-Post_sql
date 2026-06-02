-- Select Current User
select current_user;

select $$
	Man og'alarim bilan O'zbekistondagi o'rmonada g'oz va o'rdak ovlashni o'rganyapmiz.
$$;

select $message$ Hello World $message$;

select $exp$ 2 + 2 $exp$;

select $x$ 2 + 2 $y$ as x;

-- PLPGSQL
-- SQL

-- 

do
$$
	begin
		raise info '% %', 20, 'Muhammad';
	end;
$$
;

do $$
	
	declare
		name constant varchar := 'Muhammad';
		age int := 27;

	begin

		age := age + 1;

		raise info '% %', name, age;
	end;

$$;



do
$$
	declare

		movie_name character varying;

	begin

		movie_name := select name from movies where movie_id = 1;
		raise info '%', movie_name;

	end;
$$;



do
$$
	declare

		mname movies.name%type;

	begin

		select name into mname from movies where movie_id = 1;

		raise info '%', mname;

	end;
$$;

do
$$
	declare

		favorite_movie movies%rowtype;

	begin

		select * from movies into favorite_movie;

		raise info '%', favorite_movie;

	end;
$$;

create table comments (
	comment_id serial not null primary key,
	content character varying(128) not null,
	created_at timestamp with time zone default current_timestamp,
	movie_id int not null references movies(movie_id),
	user_id int not null references users(user_id)
);

comment on table comments is 'Film uchun izohlar';

insert into comments (content, movie_id, user_id) values ('Davomini qachon chiqarasizlar?', 1, 2);

insert into comments (content, movie_id, user_id) values ('Yaxshi kino ekan', 1, 3);

insert into comments (content, movie_id, user_id) values ('Yana man', 1, 3);


select
	c.movie_id,
	count(c.movie_id) as comments,
	m.name
from
	comments as c
join
	movies as m on m.movie_id = c.movie_id
group by
	c.movie_id, m.name
order by comments desc
;


select
	c.movie_id,
	count(c.movie_id) as comments,
	m.name
from
	comments as c
join
	movies as m on m.movie_id = c.movie_id
group by
	c.movie_id, m.name
limit 1
;


do
$$
	declare
		most_commented_movie record;
	begin

		select
			c.movie_id,
			count(c.movie_id) as comments,
			m.name,
			array_agg(u.name) as users
		from
			comments as c
		into
			most_commented_movie
		join
			movies as m on m.movie_id = c.movie_id
		join
			users as u on u.user_id = c.user_id
		group by
			c.movie_id, m.name
		order by comments desc
		;

		raise info 'Movie: % Comments: % Users: %',
			most_commented_movie.name,
			most_commented_movie.comments,
			most_commented_movie.users
		;

	end;
$$;


select
	c.movie_id,
	(
		select
			u.name
		from
			users as u
		where
			u.user_id = c.user_id
	) as users
from
	comments as c
group by
	c.movie_id
;







create function greeting() returns int language plpgsql as
$$
	begin

		raise info 'Hello World';

		return 1;

	end;
$$;

create or replace function greeting(x int, y int) returns int language sql as
$$
	begin
		return x + y;
	end;
$$;


create function x () returns void language plpgsql as $$
	begin
		raise info 'OK';
	end;
$$;









create or replace function some_user (id int) returns record() language plpgsql as $$
	begin
		return (select * from users where user_id = id);
	end;
$$;
