# Raw Dataset

| Empno | Deptcode | Deptlocation | Name | Job | hiredate | salary |

Example records:

| Empno | Deptcode | Deptlocation | Name | Job | hiredate | salary |
|------|------|------|------|------|------|------|
|1001|3D|Sidokumpul|Benjamin Miguet|Programmer IV|2019-10-25|133608.91|
|1002|1C|Pointe-à-Pitre|Biddy Coppock|Health Coach II|2016-12-09|135302.24|
|1003|4B|Lilla Edet|Desmond Ogbourne|Senior Cost Accountant|2020-03-24|55991.73|
|1004|1A|Lemery|Marita Dubery|Executive Secretary|2019-03-13|53720.04|
|1005|1C|Changhua|Meg Holleran|Executive Secretary|2014-10-20|73794.50|

Problems with this dataset:

• Department location is repeated for many employees  
• Department information is stored with employee information  
• Updating a department location requires updating multiple rows  
• This design causes redundancy and update anomalies

# Attributes

Empno  
Deptcode  
Deptlocation  
Name  
Job  
hiredate  
salary

# Candidate Key

Empno uniquely identifies each employee.

Candidate Key:
Empno

# First Normal Form (1NF)

The dataset satisfies 1NF because:

• Each column contains atomic values  
• There are no repeating groups  
• Each row represents a single employee

# Second Normal Form (2NF)

2NF requires that every non-key attribute is fully functionally dependent on the *whole* of a candidate key (i.e., no partial dependency on part of a composite key).

In this dataset, the candidate key is a single attribute:

- Empno

Because the key is not composite, partial dependencies cannot occur. Therefore, the table is already in 2NF.

However, the table still has redundancy because department details are stored alongside employees.

Employees
(Empno, Name, Job, hiredate, salary, Deptcode)

Departments
(Deptcode, Deptlocation)

# Third Normal Form (3NF)

3NF removes transitive dependencies (a non-key attribute depending on another non-key attribute).

Relevant functional dependencies in the raw table:

- Empno → Name, Job, hiredate, salary, Deptcode
- Deptcode → Deptlocation

This implies a transitive dependency:

- Empno → Deptcode → Deptlocation

So Deptlocation is not directly dependent on the primary key Empno; it depends on Deptcode, which is a non-key attribute in the employee row. This causes update anomalies and repeated data (many employees in the same department repeat the same Deptlocation).

Decomposition to achieve 3NF:

- **Employees**(Empno, Name, Job, hiredate, salary, Deptcode)  
  - PK: Empno  
  - FK: Deptcode → Departments(Deptcode)
- **Departments**(Deptcode, Deptlocation)  
  - PK: Deptcode

After this decomposition:

- In Employees, all non-key attributes depend only on Empno.
- In Departments, Deptlocation depends only on Deptcode.
- There is no transitive dependency inside a single relation.

Final Tables:

Employees
Empno (PK)
Name
Job
hiredate
salary
Deptcode (FK)

Departments
Deptcode (PK)
Deptlocation

