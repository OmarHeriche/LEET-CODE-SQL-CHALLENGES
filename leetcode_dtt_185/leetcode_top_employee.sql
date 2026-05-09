-- +--------------+---------+
-- | Column Name  | Type    |
-- +--------------+---------+
-- | id           | int     |
-- | name         | varchar |
-- | salary       | int     |
-- | departmentId | int     |
-- +--------------+---------+
-- id is the primary key (column with unique values) for this table.
-- departmentId is a foreign key (reference column) of the ID from the Department table.
-- Each row of this table indicates the ID, name, and salary of an employee. It also contains the ID of their department.
 

-- Table: Department

-- +-------------+---------+
-- | Column Name | Type    |
-- +-------------+---------+
-- | id          | int     |
-- | name        | varchar |
-- +-------------+---------+

create TABLE Department(
    id int primary KEY,
    name VARCHAR
);

create table Employee (
    id int PRIMARY KEY,
    name VARCHAR,
    salary int,
    departmentId int REFERENCES Department(id)
);

ALTER table Employee add CONSTRAINT pipisha 
 unique(name, salary,departmentId);

INSERT into department (id,name) VALUES
    (1,'IT'),
    (2,'Sales');

INSERT INTO Employee (id, name, salary, departmentId)
VALUES
    (1, 'Joe', 85000, 1),
    (2, 'Henry', 80000, 2),
    (3, 'Sam', 60000, 2),
    (4, 'Max', 90000, 1),
    (5, 'Janet', 69000, 1),
    (6, 'Randy', 85000, 1),
    (7, 'Will', 70000, 1);

-- todo promblem solving:start
SELECT dep."name" as Department,emp."name" as Employee, emp.salary as Salary
from employee emp
join department dep on emp.departmentid=dep.id
where emp.id in (
    SELECT patient_id from (
        select id as patient_id,salary,departmentid, DENSE_RANK() over(
            PARTITION by departmentid order by salary DESC
        ) as ranking_top_3 from employee
    ) where ranking_top_3<=3
)
order by emp.departmentid asc, emp.salary DESC;
-- todo promblem solving:end