use StreamingDB

select top 5 * from dbo.WatchHistory;

select top 5 * from dbo.Movies;

select top 5 * from dbo.Subscriptions;
select top 5 * from dbo.Users;
select top 5 * from dbo.Revenue;
select top 5 * from dbo.Reviews;   


with user_activity as (
 select user_id, count(*) as frequency, sum(watch_duration) as intensity,
 datediff(day,max(watch_date), getdate()) as recency  
 from dbo.WatchHistory
 group by user_id
),
scored as (
select *, 

-- recency score (lower is better)
case when recency <= 7 then 3
when recency <=30 then 2

else 1 end as recency_score,

-- frequency score 
case when frequency >= 5 then 3
when frequency >= 2 then 2
else 1 end as frequency_score,

-- intensity score
case when intensity >= 300 then 3
when intensity >= 100 then 2
else 1 end as intensity_score
from user_activity

)
select *,(recency_score+recency_score +intensity_score) as engagement from scored order by engagement desc