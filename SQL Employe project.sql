create table branch(
    branch_id int primary key,
    branch_name varchar(100),
    mrg_id int
 
);
drop table branch;
insert into branch (branch_id,branch_name,mrg_id) VALUES
(1,"scranton",101),
(2,"stamford",102),
(3,"corporate",108);

create table employee(
    emp_id int primary key,
    first_name varchar(200),
    last_name varchar(200),
    birth_date int,
    sex varchar(50),
    salary int,
    super_id int,
    branch_id int,
    foreign key(branch_id) references branch(branch_id) on delete cascade
);
drop table employee;
alter table employee change salary Salary int;
insert into employee (emp_id,first_name,last_name,birth_date,sex,salary,branch_id,super_id) VALUES
(1,"jan","levinson",1961-05-11,"F",1713,1,null),
(2,"michael","scott",1964-03-15,"M",3216,2,100),
(3,"josh","porter",1969-09-05,"M",23266,3,100),
(4,"anglea","martin",1971-06-25,"F",36555,2,101),
(5,"andy","bernard",1973-07-22,"M",43382,3,101);
update employee set emp_id=102 where emp_id=103;
select*from employee;
delete from branch where emp_id=101;
create table clint(
    clint_id int primary key,
    clint_name varchar(100),
    branch_id int,
    foreign key(branch_id) references branch(branch_id) on delete set null
);
drop table clint;
insert into clint (clint_id,clint_name,branch_id) VALUES
 (101,"lkdncwkl",1),
 (102,"lackawna country",2),
 (103,"fedex",3),
 (104,"john daly law,LLC",3),
 (105,"scranton whitepages",2);
drop table clint;
 create table works_with(
     emp_id int ,
     clint_id int,
     total_salary int,
     primary key (emp_id,clint_id),
     foreign key(emp_id) references employee(emp_id) on delete cascade,
     foreign key(clint_id) references clint(clint_id) on delete cascade
 );
insert into works_with (emp_id,clint_id,total_salary) VALUES
(1,101,98323),
(2,102,98892),
(3,103,32762),
(4,104,38178),
(5,105,87689);
drop table works_with;
select*from branch;
select*from employee;
select*from clint;
select*from works_with;

DESC branch;
desc employee;
select first_name,last_name,salary from employee;

------FORGINE KEY(JOINS)-----
select branch.branch_name,
branch.mrg_id,
employee.first_name,
employee.last_name,
employee.salary 
from branch
join employee on branch.branch_id = employee.branch_id;

-----FORGINE KEY(GROUP BY)-----
select employee.first_name,
employee.last_name,
count(works_with.total_salary)
from employee
join works_with on 
employee.emp_id = works_with.emp_id
group by employee.emp_id;

------
select first_name last_name from employee where salary>25000;
select first_name last_name from employee where super_id is null;

-----FORGINE KEY (UPDATE)----- 
update employee set salary=salary*1.10
where branch_id=(select branch_id from branch where branch_name="scranton");
select*from branch;
select*from employee;

select employee.first_name,
employee.last_name,
sum(works_with.total_salary) as total_salary
from employee
join works_with on 
employee.emp_id = works_with.emp_id
group by employee.emp_id,employee.first_name,employee.last_name
order by total_salary desc 
limit 3;

SELECT 
    employee.first_name,
    employee.last_name,
    SUM(works_with.total_salary) AS total_salary
FROM 
    employee
JOIN 
    works_with 
ON 
    employee.emp_id = works_with.emp_id
GROUP BY 
    employee.emp_id, employee.first_name, employee.last_name
ORDER BY 
    total_salary DESC 
LIMIT 3;

select
branch.branch_id,employee.first_name,employee.last_name as manager_name
from branch
left join 
employee on branch.mrg_id = employee.emp_id;

select 
      branch.branch_name,
      avg(employee.salary)
      as manager_salary
from branch
join
       employee on
       branch.branch_id=employee.branch_id
group by 
        branch.branch_name;