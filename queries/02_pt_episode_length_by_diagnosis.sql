--File: 02_pt_episode_length_by_diagnosis
--Question: Of the diagnoses seen in physical therapy careplans, which are the most common? What is the average, maximum
--and minimum careplan duration for these different diagnoses?
--Demonstrates: count, aggregation such as avg/min/max, multiple condition where statement
--Findings: This query highlights the 6 different diagnoses for physical therapy careplans within the database. Ankle and 
--wrist sprains are by far the most common diagnoses. However, as these conditions are the least severe, the careplans have
--a shorter average duration. ACL and patellar tendon injuries have the longest average duration of care, as these issues 
--often require surgery and longer careplans. ACL injuries have the largest range of durations out of all conditions. This
--can be due to different surgical approaches and different post-op protocols for different surgeons. 


select 
	reasondescription,
	count(reasondescription) as episode_count,
	round(avg(stop_date - start_date), 0) as avg_duration_days,
	min(stop_date - start_date) as min_duration_days,
	max(stop_date - start_date) as max_duration_days
from
	careplans 
where 
	code = '773513001' and stop_date is not null and reasondescription is not null
group by reasondescription
order by episode_count desc;