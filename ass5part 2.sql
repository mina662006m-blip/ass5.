create database cte;
with avg_price as (
    select avg(price) as avg_price
    from items
)
select *
from items
where price > (select avg_price from avg_price);

with item_count as (
    select company_id, count(*) as total
    from items
    group by company_id
)
select c.company_name, i.total
from company c
join item_count i
on c.company_id = i.company_id;

with avg_company as (
    select company_id, avg(price) as avg_price
    from items
    group by company_id
)
select c.company_name, a.avg_price
from company c
join avg_company a
on c.company_id = a.company_id
where a.avg_price > 2000;

with emp_dept as (
    select e.emp_fname, e.emp_lname, d.dept_name
    from employees e
    join departments d
    on e.emp_dept = d.dept_code
)
select concat(emp_fname, ' ', emp_lname) as full_name, dept_name
from emp_dept;


with avg_budget as (
    select avg(dept_budget) as average_budget
    from departments
)
select *
from departments
where dept_budget > (select average_budget from avg_budget);
with emp_count as (
    select emp_dept, count(*) as total
    from employees
    group by emp_dept
)
select d.dept_code, d.dept_name, e.total
from departments d
join emp_count e
on d.dept_code = e.emp_dept
where e.total > 1;