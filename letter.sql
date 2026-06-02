CREATE TABLE letters(id SERIAL NOT NULL PRIMARY KEY,
l VARCHAR (1) NOT NULL);

INSERT INTO letters (l) values ('a'),('b'),('c'),('d'),('e'),('f'),('g'),('h');

SELECT * FROM letters AS l1 WHERE(
SELECT count (l2.id) % 2=0 from letters as l2 WHERE l2.id < l1.id; );
