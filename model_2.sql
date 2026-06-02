create table clubs (
	club_id serial not null primary key,
	name varchar(64) not null
);

create table tournaments (
	tournament_id serial not null primary key,
	name varchar(64)
);

create table groups (
	group_id serial not null primary key,
	label varchar(1),
	tournament_id int not null references tournaments(tournament_id)
);

create table teams (
	team_id serial not null primary key,
	group_id int not null references groups(group_id),
	club_id int not null references clubs(club_id)
);

create table matches (
	match_id serial not null primary key,
	date date null,
	tournament_id int not null references tournaments(tournament_id)
);

create table players (
	player_id serial not null,
	match_id int not null references matches (match_id),
	team_id int not null references teams (team_id),
	goals smallint default 0
);
