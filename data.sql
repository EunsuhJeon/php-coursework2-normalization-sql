INSERT INTO departments VALUES
('3D','Sidokumpul'),
('1C','Pointe-à-Pitre'),
('4B','Lilla Edet'),
('1A','Lemery'),
('2F','Changhua'),
('5E','Manchester'),
('6G','Busan');

-- departments: example 1
-- SELECT Deptcode, Deptlocation
-- FROM departments
-- ORDER BY Deptcode;

-- -- departments: example 2
-- SELECT *
-- FROM departments
-- WHERE Deptcode = '1C';

INSERT INTO employees VALUES
(1001,'Benjamin Miguet','Programmer IV','2019-10-25',133608.91,'3D'),
(1002,'Biddy Coppock','Health Coach II','2016-12-09',135302.24,'1C'),
(1003,'Desmond Ogbourne','Senior Cost Accountant','2020-03-24',55991.73,'4B'),
(1004,'Marita Dubery','Executive Secretary','2019-03-13',53720.04,'1A'),
(1005,'Meg Holleran','Executive Secretary','2014-10-20',73794.50,'1C'),
(1006,'Chloe Park','Software Engineer','2021-06-14',84250.00,'6G'),
(1007,'Ethan Nguyen','Data Analyst','2018-09-03',61200.00,'5E'),
(1008,'Sofia Almeida','HR Officer','2017-01-27',52800.00,'1A'),
(1009,'Liam O''Connor','Network Engineer','2022-11-18',90500.00,'3D'),
(1010,'Ava Johnson','Accountant','2015-04-07',57450.00,'4B'),
(1011,'Noah Kim','Project Manager','2019-08-29',112300.00,'2F'),
(1012,'Mia Chen','Executive Secretary','2016-03-22',49800.00,'1C'),
(1013,'Oliver Smith','Software Engineer','2020-12-01',88000.00,'6G'),
(1014,'Isabella Rossi','Sales Representative','2018-05-16',64500.00,'5E'),
(1015,'James Wilson','Database Administrator','2017-10-09',99000.00,'3D'),
(1016,'Amelia Brown','Marketing Specialist','2021-02-11',71000.00,'2F'),
(1017,'Benjamin Lee','Quality Engineer','2019-07-30',76800.00,'4B'),
(1018,'Harper Davis','Customer Support','2020-04-20',46300.00,'1A'),
(1019,'Elijah Martinez','Business Analyst','2016-06-06',82500.00,'5E'),
(1020,'Evelyn Garcia','UX Designer','2022-02-08',79500.00,'6G'),
(1021,'William Taylor','Systems Administrator','2015-12-17',86200.00,'3D'),
(1022,'Abigail Moore','Data Engineer','2023-01-05',118400.00,'2F'),
(1023,'Lucas Anderson','Recruiter','2018-08-13',55600.00,'1C');

-- employees: example 1
-- SELECT Empno, Name, Job, hiredate, salary, Deptcode
-- FROM employees
-- WHERE hiredate >= '2020-01-01'
-- ORDER BY hiredate;

-- -- employees: example 2
-- SELECT Empno, Name, salary
-- FROM employees
-- ORDER BY salary DESC
-- LIMIT 5;