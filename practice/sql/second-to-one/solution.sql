with ranked_salaries as (
  select department , salary,
  dense_rank() over (
  partition by department 
  order by salary desc
  ) as salary_rank
   from employees 
)
   
   
   select distinct department , salary 
   from ranked_salaries 
   where salary_rank = 2 
   order by department asc;
