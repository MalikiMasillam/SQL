SELECT 
    job_postings_fact.job_title,
    job_postings_fact.company_id,
    company_dim.name
from    
    job_postings_fact
left JOIN   
    company_dim
ON
    company_dim.company_id = job_postings_fact.company_id
where 
    job_postings_fact.job_title like '%Data_Scientist%'
Limit 25;






SELECT  
    job_postings_fact.job_id,
    job_postings_fact.job_title,
    job_postings_fact.company_id,
    company_dim.name,
    skills_dim.skills,
    job_postings_fact.job_location,
    job_postings_fact.job_health_insurance
 from 
    job_postings_fact
inner JOIN  
    skills_job_dim
on 
    skills_job_dim.job_id = job_postings_fact.job_id
inner join 
    skills_dim
ON
    skills_dim.skill_id = skills_job_dim.skill_id
WHERE   
    job_postings_fact.job_location = 'New York' AND
    job_postings_fact.job_health_insurance = 'TRUE'
Limit 25;

select (56 + 9)^4 as result; 




SELECT  
    skills_dim.skills as Skills,
    count(skills_job_dim.job_id) as Countt,
    avg(job_postings_fact.salary_year_avg) as Annual
from 
    skills_dim
left join 
    skills_job_dim
ON
    skills_dim.skill_id = skills_job_dim.skill_id
left JOIN
    job_postings_fact
ON 
    skills_job_dim.job_id = job_postings_fact.job_id
GROUP BY   
    Skills 
order by 
    Countt DESC
Limit 25;

select 
    job_postings_fact.job_posted_date :: date
FROM    
    job_postings_fact
Limit 10;

SELECT  
    extract(Month from job_postings_fact.job_posted_date)
from    
    job_postings_fact
limit 10;

SELECT
    extract(month from job_postings_fact.job_posted_date) as MOnths,
    count(job_postings_fact.job_id) as Countt
from    
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
group BY    
    MOnths
ORDER BY
    MOnths ASC;

select
    job_postings_fact.job_schedule_type as Schedule,
    count(job_postings_fact.job_id) as ID,
    avg(job_postings_fact.salary_year_avg) as Yearly,
    avg(job_postings_fact.salary_hour_avg) as Hourly
FROM    
    job_postings_fact
WHERE
    job_postings_fact.job_posted_date > '2023-06-01'
Group BY
    Schedule
order by 
    ID DESC;

-- ouu shii(gagi nakalimutan ko may ganito)

SELECT
    extract(months from job_postings_fact.job_posted_date) as Quarter,
    count(company_dim.name) as COUNTTT
from    
    job_postings_fact
Left JOIN 
    company_dim
ON
    job_postings_fact.company_id = company_dim.company_id
WHERE
    extract(months from job_postings_fact.job_posted_date) in ('4','5','6') AND
    job_postings_fact.job_health_insurance = 'TRUE'
GROUP BY
    extract(months from job_postings_fact.job_posted_date);



Create table January_Jobs as    
    Select *
    from   
         job_postings_fact
    Where 
        extract(months from job_postings_fact.job_posted_date) = '1';

select
    Count(job_postings_fact) as bitch_ass_nigga,
    case
        when job_postings_fact.job_location = 'Anywhere' then 'Remote'
        when job_postings_fact.job_location like '%New_York%' THEN 'Local'
        Else 'Onsite'
    End as location_category
from
    job_postings_fact
Where
    job_title_short = 'Data Analyst'
Group BY
    location_category;


/* Ok so i need to list it so i wont get confused heeheheheh
Low salary - below 75k      below 25
Standard is between 75k     and 115k  25 to 50
High is 115k above          50 above
*/



Select
    job_postings_fact.job_id as ID,
    job_postings_fact.job_title_short as Job,
    company_dim.name as Company,
    job_postings_fact.salary_year_avg as Yearly,
Case 
    when job_postings_fact.salary_year_avg > 115000 then 'High'
    when job_postings_fact.salary_year_avg between 75000 and 115000 then 'Standard'
    Else 'Low Salary'
End as Yearly_Category,
    job_postings_fact.salary_hour_avg * 2080 as Hourly_to_yearly,
Case 
    when job_postings_fact.salary_hour_avg * 2080 > 115000 then 'High'
    when job_postings_fact.salary_hour_avg * 2080 between 75000 and 115000 then 'Standard'
    Else 'Low Salary'
End as Hourly_Category_into_years,
    job_postings_fact.job_countries as Country,
    company_dim.link_google as Where_to_apply
from
    job_postings_fact
Left join 
    company_dim
On
    job_postings_fact.company_id = company_dim.company_id 
Where   
    job_postings_fact.job_title_short = 'Data Analyst' and
    (
        job_postings_fact.salary_year_avg IS NOT NULL or
    job_postings_fact.salary_hour_avg IS NOT NULL
    )
Limit 100;

Select
    job_postings_fact.job_id
from 
    job_postings_fact
Limit 15;

Create table February_Jobs as    
    Select *
    from   
         job_postings_fact
    Where 
        extract(months from job_postings_fact.job_posted_date) = '2';

Create table March_Jobs as    
    Select *
    from   
         job_postings_fact
    Where 
        extract(months from job_postings_fact.job_posted_date) = '3';

Select
    job_postings_fact.job_title_short as JOBS,
    avg(job_postings_fact.salary_year_avg) MONEY,
Case
    When avg(job_postings_fact.salary_year_avg) > 120000 then 'MASSIVE'
    When avg(job_postings_fact.salary_year_avg) between 80000 and 120000 then 'MID'
    Else 'CLANKING'
End What_you_Are
from
    job_postings_fact
Group BY
    JOBS
Order BY
    MONEY DESC;

Select -- you know why though??
    *
from
    company_dim
Limit 10;

Select
    company_dim.name as Company,
    count(job_postings_fact.job_id) as Job_number,
    avg(job_postings_fact.salary_year_avg) as Salary
from
    job_postings_fact
Left join
    company_dim
on
    job_postings_fact.company_id = company_dim.company_id
Group BY
    Company 
Order by 
Job_number DESC
Limit 10


Select *
from
    (Select *
    from job_postings_fact
    where
        extract(month from job_postings_fact.job_posted_date) = 1
    )
limit 15;
    
with
    January_Jobs as
    (
       Select *
        from job_postings_fact
        where
              extract(month from job_postings_fact.job_posted_date) = 1
    )
Select *
From January_Jobs
Limit 15;


Select
    job_postings_fact.company_id,
    company_dim.name,
    job_postings_fact.job_no_degree_mention as Degree
From 
    job_postings_fact
Where 
    job_postings_fact.job_no_degree_mention = 'TRUE' and
    (
    Where
        company_dim.name
    From company_dim
    left join
        job_postings_fact
    on 
        company_dim.company_id = job_postings_fact.company_id
    )
LIMIT 15;

Select
    company_dim.name as Company
from
    company_dim
where
    company_dim.company_id in 
    (
    select
        job_postings_fact.company_id
    from
        job_postings_fact
    Where
        job_postings_fact.job_no_degree_mention = TRUE
    )
Limit 15

with
    company_dim as 
    (
    select
        job_postings_fact.company_id,
        count(job_postings_fact.company_id)
    from
        job_postings_fact
    GROUP BY
        job_postings_fact.company_id
    )

select 
    company_dim.company_id,
    count(company_dim.company_id)
from
    company_dim
group BY
    company_dim.company_id
order BY
    count(company_dim.company_id) DESC



select
    company_dim.name as Company,
    count(job_postings_fact.company_id) as Count
from
    company_dim
left join
    job_postings_fact
on
    company_dim.company_id = job_postings_fact.company_id
Group BY
    Company 
Order BY
    Count DESC

Select
    job_postings_fact.job_countries as Country,
    count(job_postings_fact.job_countries) as Number
from
    job_postings_fact
Group BY
    Country
Order BY
    Number DESC


with job_count AS
    (
    select
        job_postings_fact.company_id,
        count(job_postings_fact.company_id) as Count
    From
        job_postings_fact
    Group BY
        job_postings_fact.company_id
    )
Select 
    company_dim.name,
    job_count.Count
  
from 
    company_dim
left join   
    job_count
on
    job_count.company_id = company_dim.company_id
Order BY
    job_count.Count DESC;



select *
from  
  skills_dim   


select *
from  
  skills_job_dim  
limit 100







select
    company_dim.name as Company,
    count(company_dim.name) as Hiring_Count,
Case
    when count(company_dim.name) > 50 then 'large'
    when count(company_dim.name) between 10 and 50 then 'medium'
    else 'small'
End
    Hiring_size
from
   company_dim
left join
    job_postings_fact
on
    company_dim.company_id = job_postings_fact.company_id
Where 
    company_dim.name is NOT NULL

Group BY
    Company
order BY
    Hiring_Count

skills_dim.skills

select
    company_dim.name,
    job_postings_fact.company_id
from
    company_dim
left join
    job_postings_fact
on
     company_dim.company_id = job_postings_fact.company_id
    
limit 200;





with remote_job AS
(
select
    count(job_postings_fact.job_work_from_home) as Count,
    skills_job_dim.skill_id
From
    job_postings_fact
left join 
    skills_job_dim
On
    job_postings_fact.job_id = skills_job_dim.job_id
Where
    job_postings_fact.job_work_from_home = 'TRUE' and
    job_postings_fact.job_title_short = 'Data Analyst'
Group BY
    skills_job_dim.skill_id
)
select
    remote_job.skill_id,
    skills_dim.skills,
    remote_job.Count
from
    skills_dim
inner join
    remote_job
ON
   skills_dim.skill_id = remote_job.skill_id
ORDER BY
    remote_job.Count DESC
Limit 5;


select
    Q1.salary_year_avg,
    Q1.job_location,
    Q1.job_via,
    Q1.job_posted_date :: DATE
From(
    Select * 
    from January_Jobs
    UNION ALL
    Select *
    from February_Jobs
    UNION ALL
    Select *
    From March_Jobs
) as Q1
Where
    Q1.salary_year_avg > 70000 and
    Q1.job_title_short = 'Data Analyst'

Select DISTINCT
    job_postings_fact.job_title_short
From 
    job_postings_fact



     


