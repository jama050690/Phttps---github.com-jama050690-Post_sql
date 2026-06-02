

do
$$
	begin

		-- for i in 1..10 loop
		-- for i in reverse 10..1 loop
		for i in reverse 10..1 by 2 loop

			raise info '%', i;

		end loop;
	end;
$$
;





do
$$
	declare
		i text;
	begin

		for i in select name::text from movies loop

			raise info '%', i;

		end loop;
	end;
$$
;

-- select * from movies where movie_id in (1, 2);



do
$$
	declare
		q text := 'select * from';
		t text := 'movies';
		r record;
	begin

		for r in execute q || ' ' || t loop

			raise info '%', r.name;

		end loop;
	end;
$$;













select *
from generate_series(1, 10)
;

select *
from generate_series(0.1, 10, 0.1)
;

select extract(year from table1.year)
from generate_series(
	'1994-01-13 00:00'::timestamp,
	'2021-01-13 00:00'::timestamp,
	'1 year'
) as table1(year)
;


insert into users(user_id, name)
select t.n, 'User' || t.n
from generate_series(20000000, 100000000) as t(n)
;


select get_users(100, 'even'); -- odd

-- Abdulloh 1
-- Said 3
-- Ali 5
-- Vali 6
-- Sher 7
