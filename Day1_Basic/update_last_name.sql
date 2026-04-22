CREATE TABLE person(
INT Id PRIMARY KEY,
name varchar(50) NOT NULL,
lastname varchar(50)
address varchar(50) 
city varchar(50)
);
INSERT INTO person VALUES (1, 'Ola','hansen ','Timotevin', 'Sandnes');
INSERT INTO person VALUES (2, 'Dev', 'kumar','Borvgn 23','Sandnes');
INSERT INTO person VALUES (3, 'Svendson','Tove','Brovgn23','Stavenger');
INSERT INTO person values (4,'Nilsen','Kari','Bakken 2','Stavenger');
SELECT FROM person;
DELETE FROM person
WHERE lastname='hansen'and name='Ola';
SELECT* FROM person
FROM city
WHERE city LIKE 's%'

SELECT*
