CREATE TABLE departments (
    Deptcode VARCHAR(5) PRIMARY KEY,
    Deptlocation VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    Empno INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Job VARCHAR(100),
    hiredate DATE,
    salary DECIMAL(10,2),
    Deptcode VARCHAR(5),
    FOREIGN KEY (Deptcode) REFERENCES departments(Deptcode)
);