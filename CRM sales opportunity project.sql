Select * 
from sales_pipeline ;
Select count(*)
from sales_pipeline;
Select count(distinct(sales_agent))
from sales_pipeline; 
select count(distinct(account))
from sales_pipeline;
select count(distinct(deal_stage))
from sales_pipeline;
select distinct(deal_stage)
from sales_pipeline; 
select deal_stage , count(*) as total_deals 
from sales_pipeline
group by deal_stage;
select product,count(product) as high_demand 
from sales_pipeline 
group by product
order by high_demand DESC;
select count(*) 
 from sales_pipeline 
 where close_value = 0  and deal_stage = 'won';
Select opportunity_id, count(*) as duplicate_id 
from sales_pipeline
group by opportunity_id
having count(*) > 1 ;
Select sales_agent, sum(close_value) as highest_total_revenue 
from sales_pipeline 
group by sales_agent 
order by highest_total_revenue DESC;
select sales_agent,count(close_value) as max_number_deal
from sales_pipeline
group by sales_agent
order By max_number_deal DESC; 
select sales_agent, avg(close_value) as highest_avg_revenue 
from sales_pipeline 
group by sales_agent
order by highest_avg_revenue DESC;
Select * from Products ;
Select product,sum(close_value) as highest_total_revenue 
from sales_pipeline
group by product 
order by highest_total_revenue DESC;
Select * from accounts;
select account, sum(revenue) as highest_revenue
from accounts 
group by account 
order by highest_revenue DESC; 
select product , count(opportunity_id) as max_number_deals 
from sales_pipeline 
group by product
order by max_number_deals DESC;
select product, count(deal_stage) as lost_deal 
from sales_pipeline
where deal_stage = 'Lost'
group by product 
order by lost_deal DESC;
select sales_agent,product,a.account
from sales_pipeline s_p
inner join accounts a 
on a.account = s_p.account;
select s_p.sales_agent,Round(sum(a.revenue),2) as highest_total_revenue,s_t.manager
from sales_pipeline s_p
inner join sales_teams s_t
on s_p.sales_agent = s_t.sales_agent
inner join accounts a 
on s_p.account =a.account 
group by s_p.sales_agent, s_t.manager
order by highest_total_revenue DESC;
select p.product,s_p.sales_agent,s_t.manager
from products p
inner join sales_pipeline s_p
on p.product=s_p.product
inner join sales_teams s_t
on s_t.sales_agent= s_p.sales_agent;
select s_t.manager,round(sum(a.revenue),2) as highest_total_revenue 
from sales_teams s_t
inner join sales_pipeline s_p
on s_t.sales_agent = s_p.sales_agent
inner join accounts a 
on s_p.account = a.account 
group by s_t.manager 
order by highest_total_revenue DESC;
select s_t.manager,count(s_p.deal_stage) as highest_number_lost_deal
from sales_pipeline s_p 
inner join sales_teams s_t 
on s_p.sales_agent = s_t.sales_agent
where deal_stage = 'lost'
group by s_t.manager 
order by highest_number_lost_deal DESC;
Select p.product,s_t.manager,round(sum(a.revenue),2) as highest_revenue
from sales_pipeline s_p 
inner join products p 
on p.product = s_p.product 
inner join sales_teams s_t
on s_t.sales_agent = s_p.sales_agent
inner join accounts a
on s_p.account = a.account 
group by p.product,s_t.manager  
order by highest_revenue DESC;
select s_p.sales_agent,count(*) as won_deals 
from sales_pipeline s_p
where deal_stage = 'won'
group by s_p.sales_agent 
having count(*) > 100 ;
select s_p.sales_agent,sum(s_p.close_value) as total_won_value 
from sales_pipeline s_p
where deal_stage = 'won'
group by s_p.sales_agent 
having sum(s_p.close_value) > 100000;
select s_p.sales_agent,sum(s_p.close_value) as total_won_revenue
from sales_pipeline s_p 
where deal_stage = 'won'
group by s_p.sales_agent
having sum(s_p.close_value) 
order by total_won_revenue DESC
limit 5;
select  s_p.product,max(a.revenue) as highest_total_revenue
from sales_pipeline s_p
Inner join accounts a 
on a.account = s_p.account 
group by s_p.product 
order by highest_total_revenue 
limit 1;
select s_p.product,count(s_p.deal_stage) as won_deals 
from sales_pipeline s_p
where deal_stage = 'won'
group by s_p.product
order by won_deals DESC;
select  account, revenue 
from accounts a
where revenue > ( select avg(revenue)
                from accounts ) ;
select sales_agent,won_deals 
from (select sales_agent, count(*) as won_deals 
from sales_pipeline 
where deal_stage = 'won'
group by sales_agent ) as agent_stats
where won_deals > 
(select avg(won_deals) 
from (select count(*) as won_deals 
from sales_pipeline 
where deal_stage = 'won'
group by sales_agent )
as avg_stats );
select 
deal_stage,opportunity_id, 
case 
when close_value  >= 10000 then 'high value'
when close_value between  5000  and 9999 then 'medium value'
else 'low value' 
end as deal_category
from sales_pipeline s_p
order by close_value desc;
select opportunity_id,deal_stage,
case 
when deal_stage = 'won' then 'success'
when deal_stage = 'lost' then 'Failure'
else 'in progress'
end as deal_stage 
from sales_pipeline s_p
order by deal_stage DESC;
select deal_stage, 
case
 when deal_stage = 'won' then 'closed'
 when deal_stage = 'lose' then 'closed'
 else 'open'
 end as deal_status 
 from sales_pipeline s_p
 order by  deal_stage DESC;
 select  account,deal_stage, 
 case 
 when close_value >= 15000  then 'Excellent' 
 when close_value  between 10000 and 14999 then 'good'
 else 'average'
 end as deal_stage 
 from sales_pipeline s_p 
 order by deal_stage  DESC;
 select sales_agent,deal_stage,
 case 
 when deal_stage >= 100 then ' Excellent'
 when deal_stage between 50 and 99 then 'good'
 else 'needs improvement'
  end as  deal_stage
 from sales_pipeline s_p
 order by deal_stage DESC;
 select opportunity_id, close_value,
 rank () over(order by close_value DESC) as same_rank 
 from sales_pipeline;
 Select opportunity_id,sales_agent,close_value,
 row_number() over( order by close_value DESC) as highest_value
 from sales_pipeline 
 Limit 1;
 select opportunity_id,close_value,
 Dense_rank () over ( order by close_value Desc ) as Rank_values 
 from sales_pipeline;
 Select opportunity_id,sales_agent,close_value, 
 LAG (close_value) over ( order by close_value DESC) as previous_row_value
 from sales_pipeline;
 select opportunity_id, close_value,
 LEAD ( close_value) over ( order by close_value DESC ) as next_close_value 
 from sales_pipeline;
 use crm_sales;
 select opportunity_id,close_value,
 first_value (close_value)
 over (partition by sales_agent
 order by  close_value DESC ) as Highest_Salary
 from sales_pipeline;
 select opportunity_id,close_value,
 first_value (close_value)
 over (partition by sales_agent
 order by close_value ASC) as lowest_value 
 from sales_pipeline;
 select opportunity_id,sales_agent,close_value,
 first_value ( close_value)  
 over ( partition by sales_agent 
 order by close_value DESC ) as highest_deal,
 first_value(close_value)
 over (partition by sales_agent
 order by close_value ASC ) as lowest_deal 
 from sales_pipeline;
 Select opportunity_id,sales_agent,close_value,
 last_value (close_value) 
 over (partition by sales_agent
 order by close_value ASC
 Rows Between unbounded preceding and unbounded following ) as highest_deal
 from sales_pipeline;
 select*from sales_pipeline;
 SELECT opportunity_id,
       sales_agent,
       close_value,
       LAST_VALUE(close_value) OVER (
           PARTITION BY sales_agent
           ORDER BY close_value ASC
           ROWS BETWEEN UNBOUNDED PRECEDING
           AND UNBOUNDED FOLLOWING
       ) AS highest_deal
FROM sales_pipeline
ORDER BY sales_agent, close_value;
 SELECT sales_agent,
       close_value
FROM sales_pipeline
WHERE sales_agent = 'Darcel Schlecht'
ORDER BY close_value;
Select opportunity_id,sales_agent,close_value,
Last_value(close_value) 
over (partition by sales_agent
order by close_value ASC 
Rows between unbounded preceding and unbounded following ) as lowest_deal,
from sales_pipeline 
order by sales_agent,close_value;
select opportunity_id,sales_agent,close_value,
last_value (close_value)
over ( partition by sales_agent 
order by close_value DESC
rows  between unbounded preceding and unbounded following ) as lowest_deal,
last_value (close_value)
over ( partition by sales_agent 
order by close_value ASC
rows  between unbounded preceding and unbounded following ) as highest_deal 
from sales_pipeline;
Select product,sum(close_value) as highest_revenue
from sales_pipeline 
group by product 
order by highest_revenue  DESC ;
select s_t.regional_office,sum(close_value) as highest_revenue
from sales_pipeline s_p
Inner join sales_teams s_t
on s_p.sales_agent = s_t.sales_agent 
group by s_t.regional_office,s_p.sales_agent
order by highest_revenue DESC;
select deal_stage,engage_date,count(*) as number_of_deals
from sales_pipeline
group by deal_stage,Engage_date 
order by number_of_deals DESC;
select sales_agent,avg(close_value) as average_deal_size 
from sales_pipeline
group by sales_agent 
order by average_deal_size DESC;
select sales_agent,sum(close_value) as total_revenue 
from sales_pipeline
group by sales_agent 
order by total_revenue DESC
Limit 5;
select product,sum(close_value) as total_revenue 
from sales_pipeline
group by product 
order by total_revenue DESC 
limit 5;
  select deal_stage,count(*) as number_of_opportunity 
  from sales_pipeline
  where deal_stage in('lost' , 'won')
  group by deal_stage
  order by number_of_opportunity DESC;
  SELECT 
    COUNT(*) AS total_opportunities,
    SUM(CASE 
            WHEN deal_stage = 'Won' THEN 1 
            ELSE 0 
        END) AS won_opportunities,
    ROUND(
        SUM(CASE 
                WHEN deal_stage = 'Won' THEN 1 
                ELSE 0 
            END) * 100.0 / COUNT(*),
        2
    ) AS win_rate
FROM sales_pipeline;


 
 
    









 