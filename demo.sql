select json { 'department' : d.department_name, 
              'employees'  : json_array_agg(last_name) }
from departments d,
     employees   e
where d.department_id = e.department_id
group by d.department_name; 

select json { 'department' : d.department_name, 
              'employees'  :  json_array_agg2 ( json { last_name, job_id, salary } ) }                
from departments d,
     employees   e
where d.department_id = e.department_id
group by d.department_name;               