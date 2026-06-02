select
	g.label as group,
	c.name as club
from teams as t
natural join groups as g
natural join clubs as c
where g.tournament_id = 1
order by g.label
;

select
	g.label as group,
	array_agg(c.name) as club
from teams as t
natural join groups as g
natural join clubs as c
where g.tournament_id = 1
group by g.group_id
order by g.label
;






select
	g.label as group,
	c.name as club,
	m.date as match_day
from players as p
natural join teams as t
join groups as g on g.group_id = t.group_id
join clubs as c on c.club_id = t.club_id
natural join matches as m
where m.tournament_id = 1 and m.match_id = 1
;


select
	g.label as group,
	c.name as club,
	m.date as match_day
from players as p
natural join teams as t
join groups as g on g.group_id = t.group_id
join clubs as c on c.club_id = t.club_id
natural join matches as m
where m.tournament_id = 1 and g.group_id = 1
;