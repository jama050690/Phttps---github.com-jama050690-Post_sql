insert into tournaments (name) values ('Najot Ta''lim Cup 2021');

insert into clubs (name) values ('Gophers'), ('Flutter');
insert into clubs (name) values ('Foundation #80'), ('Foundation #60'), ('Nodejs #100');

insert into groups (label, tournament_id) values ('A', 1);
insert into groups (label, tournament_id) values ('B', 1);
insert into groups (label, tournament_id) values ('C', 1);
insert into groups (label, tournament_id) values ('D', 1);

insert into teams (group_id, club_id) values (1, 2);
insert into teams (group_id, club_id) values (2, 1);
insert into teams (group_id, club_id) values (1, 3);
insert into teams (group_id, club_id) values (2, 5);
insert into teams (group_id, club_id) values (3, 4);

insert into matches(date, tournament_id) values ('20-09-2021', 1);
insert into matches(date, tournament_id) values ('21-09-2021', 1);
insert into matches(date, tournament_id) values ('22-09-2021', 1);
insert into matches(date, tournament_id) values ('23-09-2021', 1);

insert into players(match_id, team_id) values (1, 1);
insert into players(match_id, team_id) values (1, 3);

insert into players(match_id, team_id) values (2, 2);
insert into players(match_id, team_id) values (2, 4);
