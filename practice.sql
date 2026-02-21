 select * from employees;
+-------+---------+--------+--------+
| EmpID | EmpName | DeptID | Salary |
+-------+---------+--------+--------+
|   101 | Ravi    |     10 |  50000 |
|   102 | Priya   |     20 |  60000 |
|   103 | Arjun   |     30 |  45000 |
|   104 | Meena   |   NULL |  40000 |
|   105 | Kiran   |     40 |  55000 |
+-------+---------+--------+--------+
5 rows in set (0.01 sec)

mysql> select * from managers;
+-----------+-------------+--------+
| ManagerID | ManagerName | DeptID |
+-----------+-------------+--------+
|       201 | Suresh      |     10 |
|       202 | Anita       |     20 |
|       203 | Rahul       |     30 |
+-----------+-------------+--------+

SELECT E.EMPNAME,AVG(E.SALARY) FROM EMPLOYEES AS E LEFT JOIN DEPARTMENTS AS D ON E.DEPTID=D.DEPTID GROUP BY E.EMPNAME;
+---------+---------------+
| EMPNAME | AVG(E.SALARY) |
+---------+---------------+
| Ravi    |    50000.0000 |
| Priya   |    60000.0000 |
| Arjun   |    45000.0000 |
| Meena   |    40000.0000 |
| Kiran   |    55000.0000 |
+---------+---------------+

 SELECT E.DEPTID FROM EMPLOYEES AS E LEFT JOIN DEPARTMENTS AS D ON E.DEPTID=D.DEPTID WHERE E.SALARY>50000;
+--------+
| DEPTID |
+--------+
|     20 |
|     40 |
+--------+

 SELECT E.DEPTID FROM EMPLOYEES AS E LEFT JOIN DEPARTMENTS AS D ON E.DEPTID=D.DEPTID WHERE E.SALARY<50000;
+--------+
| DEPTID |
+--------+
|     30 |
|   NULL |
+--------+

SELECT * FROM EMPLOYEES AS E LEFT JOIN DEPARTMENTS AS D ON E.DEPTID=D.DEPTID WHERE E.EMPNAME IN(SELECT E.EMPNAME HAVING COUNT(EMPNAME)=1);
+-------+---------+--------+--------+--------+----------+
| EmpID | EmpName | DeptID | Salary | DeptID | DeptName |
+-------+---------+--------+--------+--------+----------+
|   101 | Ravi    |     10 |  50000 |     10 | HR       |
|   102 | Priya   |     20 |  60000 |     20 | IT       |
|   103 | Arjun   |     30 |  45000 |     30 | Finance  |
|   104 | Meena   |   NULL |  40000 |   NULL | NULL     |
|   105 | Kiran   |     40 |  55000 |     40 | Support  |
+-------+---------+--------+--------+--------+----------+


