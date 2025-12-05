create or replace json collection view hr_data_v1
as
select json { 'department' : d.department_name, 
              'employees'  : json_array_agg(last_name) }
from departments d,
     employees   e
where d.department_id = e.department_id
group by d.department_name; 

create or replace json collection view hr_data_v2
as
select json { 'department' : d.department_name,
              'no_of_emps' : count(*),
              'max_sal'    : max(e.salary),
              'min_sal'    : min(e.salary),
              'avg_sal'    : avg(e.salary),  
              'employees'  : json_array_agg2 ( json { e.last_name,
                                                       e.first_name,
                                                       e.email,
                                                       e.job_id,
                                                       e.hire_date,
                                                       e.salary,
                                                       e.commission_pct, 
                                                       e.bonus} ) }                
from departments d,
     employees   e
where d.department_id = e.department_id
group by d.department_name;               