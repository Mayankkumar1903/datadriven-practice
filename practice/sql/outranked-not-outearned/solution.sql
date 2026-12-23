select e.emp_name as employee , e.salary as emp_salary
 , m.emp_name as manager , m.salary as mgr_salary ,
  (e.salary - m.salary) as pay_gap
from employees e join employees m 
on e.manager_id = m.employee_id
where e.salary > m.salary
order by pay_gap desc, e.emp_name asc;
