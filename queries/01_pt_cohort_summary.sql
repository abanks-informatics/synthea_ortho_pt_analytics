--File: 01_pt_cohort_summary.sql
--Question: What are the general demographic details of physical therapy patients within the database?
--Demonstrates: inner join, count distinct, group by, over() window function, round
--Findings:Isolates patients with a physical therapy careplan (signified by SNOMED CODE 773513001) from the 
--overall database. Determined that 523 of these patients were female (49.1%) and that 543 of these patients
--were male (50.9%). This is typical gender population split for orthopedic PT. The average age of female 
--patients in physical therapy was 63.5 years, while the average age of male patients in physical therapy
--was 61.3 years. This demonstrates that females tend to be of a slightly older age when receiving orthopedic
--PT care. 

select 
	pt.gender,
	count(distinct pt.id) as unique_patients,
	round(100.0 * count(distinct pt.id)/sum(count(distinct pt.id)) over(),1) as pct_of_patients,
	round(avg(extract(year from age(cp.start_date, pt.birthdate))), 1) as avg_age_pt
from 
	patients pt
	inner join careplans cp
	on pt.id = cp.patient
where cp.code = '773513001'
group by pt.gender;
