use StreamingDB

select * from dbo.Subscriptions

-- Movies by genre 
--select genre, count(*) as total_movies from dbo.Movies group by genre;

-- users by subscription type

select s.plan_type,count(u.user_id) as Total_user from dbo.Users as u
join dbo.Subscriptions as s
on u.user_id = s.user_id 
group by s.plan_type;

-- Genre-wise watch time

select m.genre, sum(w.watch_duration) as Total_watchtime 
from dbo.WatchHistory as w
join dbo.Movies as m
on w.movie_id = m.movie_id
group by m.genre
order by Total_watchtime desc;

-- churn segmentation
select 
plan_type, count(distinct user_id) as total_customers,
count(distinct case when end_date < getdate()then user_id end) as churned_users,
(count(distinct case when end_date < getdate()
then user_id end) * 100.0 )/count(distinct user_id) as churn_rate
from dbo.Subscriptions
group by plan_type;


-- engagement levels(How much they watch,How often they watch,How recently they watched)
-- user activity 
with user_activity as(
select user_id, count(*) as total_watches, sum(watch_duration) as total_watchtime,max(watch_date) as 
last_watch_date from dbo.WatchHistory
group by user_id),

-- user engagement based on last watch date
user_enagement as(select ua.*,datediff(day,last_watch_date,getdate()) as day_inactive from user_activity as ua)

select u.user_id,u.username,ue.total_watches,ue.total_watchtime,ue.last_watch_date,ue.day_inactive,
 case when ue.day_inactive <= 7 then 'Highly Engaged'
 when ue.day_inactive between 8 and 30 then 'Moderately Engaged'
 when ue.day_inactive > 30 then 'Low Engaged'
 else 'Unknown' end as engagement_level
from user_enagement as ue
join dbo.users as u 
on ue.user_id = u.user_id





-- Movie ranking via window functions
select  m.title,m.genre,count(w.watch_id) as Total_views,
rank() over(order by count(w.watch_id)  desc) as movie_rank,
dense_rank() over(order by count(w.watch_id) desc) as dense_movie_rank
from dbo.WatchHistory as w
join dbo.Movies as m
on w.movie_id = m.movie_id
group by m.title,m.genre;

-- engagement score functions(frequency of watches, total watch time intensity, recency of last watch)
-- Engagement Score = Recency + Frequency + Intensity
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

-- monthly watch views
select 
format(watch_date, 'yyyy-mm')as month, count(*) as Total_views,sum(watch_duration) as Total_watchtime
from dbo.WatchHistory as w
group by format(watch_date, 'yyyy-mm')
order by month


