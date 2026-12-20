create database ass_5;
select * from items;
select avg(i.price) as averge_price ,c.company_name
from items i join company c 
on i.company_id=c.company_id
group by c.company_name;

select avg(i.price) as averge_price ,c.company_name
from items i join company c 
on i.company_id=c.company_id
group by c.company_name
having avg(i.price)> (select avg(price) from items)
;

select i.item_id ,i.item_name,i.price,
c.company_name from items i 
join company c 
on i.company_id =c.company_id
where i.price > (select avg(price) from items);

select e.emp_id, e.emp_fname,e.emp_lname,
d.dept_code
from employees e join departments d
on e.emp_dept=d.dept_code
where dept_budget> (select avg(dept_budget) from departments);

select d.dept_code, count(e.emp_id) as emp_count
from departments d
join employees e
on d.dept_code = e.emp_dept
group by d.dept_code
having count(e.emp_id) > (
    select avg(emp_count)
    from (
        select count(emp_id) as emp_count
        from employees
        group by emp_dept
    ) as dept_counts
);
select avg(price),company_id 
from items 
group by company_id;

select *
from items i
where price < (
    select avg(price)
    from items
    where company_id = i.company_id
);
select d.dept_code,d.dept_name,
count(e.emp_id) as total_emp from departments d
join employees e 
on e.emp_dept=d.dept_code
group by d.dept_code,d.dept_name
having count(e.emp_id)=1;

select c.company_name, avg(i.price) as average_price
from company c join items i
group by c.company_name 
having avg(i.price)=(select avg(price)from items);

select e.emp_id, e.emp_fname, e.emp_lname, d.dept_code
from employees e
join departments d
on e.emp_dept = d.dept_code
where d.dept_budget < (
    select avg(dept_budget)
    from departments
);