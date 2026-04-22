CREATE TABLE student(
INT Id PRIMARY KEY,
name varchar(50) NOT NULL,
age INT,
branch varchar(50) UNIQUE
);
INSERT INTO student VALUES (10321, 'Rahul',' 23', 'ECE');
INSERT INTO student VALUES (20934, 'Dev', '22','b.com');
INSERT INTO student VALUES (39032, 'pinki','20','b.sc ');
INSERT INTO student values (32562,'ram','45','CA');
INSERT INTO student values (34532,'Pawan','189','Acc');
SELECT name,age FROM student;
UPDATE student SET branch = 'b.tech',WHERE name='Rahul';
