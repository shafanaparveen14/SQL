CREATE TABLE EMPLOYEE (
  ID INT,
  name varchar,
  work varchar
);


INSERT INTO EMPLOYEE VALUES (1, 'Rahul', 'Sales');
INSERT INTO EMPLOYEE VALUES (2, 'Dev', 'Accounting');
INSERT INTO EMPLOYEE VALUES (3, 'Javed', 'Sales');


SELECT name, ID FROM EMPLOYEE ;