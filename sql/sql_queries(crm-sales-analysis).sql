-- MavenTech: B2B Sales Pipeline Analysis
-- SQL queries run in BigQuery on the table crm.opportunities

-- 2.1 Overview
SELECT COUNT(opportunity_id) AS total_opportunities,
       COUNTIF(deal_stage = 'Won') AS won_opportunities,
       SUM(close_value) AS total_value
FROM `portfolio-data-517310`.crm.opportunities;

-- 2.2 Company-wide win rate
SELECT ROUND(COUNTIF(deal_stage = 'Won') / (COUNTIF(deal_stage = 'Won') + COUNTIF(deal_stage = 'Lost')), 2) AS win_rate
FROM `portfolio-data-517310`.crm.opportunities;

-- 2.3 Performance by regional office
SELECT regional_office,
       COUNT(opportunity_id) AS total_opportunities,
       COUNTIF(deal_stage = 'Won') AS won_opportunities,
       SUM(close_value) AS total_value,
       ROUND(COUNTIF(deal_stage = 'Won') / (COUNTIF(deal_stage = 'Won') + COUNTIF(deal_stage = 'Lost')), 2) AS win_rate
FROM `portfolio-data-517310`.crm.opportunities
GROUP BY regional_office
ORDER BY total_value DESC;

-- 2.4 Performance by manager (team)
SELECT manager,
       SUM(close_value) AS total_value,
       ROUND(COUNTIF(deal_stage = 'Won') / (COUNTIF(deal_stage = 'Won') + COUNTIF(deal_stage = 'Lost')), 2) AS win_rate
FROM `portfolio-data-517310`.crm.opportunities
GROUP BY manager
ORDER BY total_value DESC;

-- 2.5 Sales agent ranking by revenue
SELECT sales_agent,
       SUM(close_value) AS total_value,
       COUNTIF(deal_stage = 'Won') AS total_won,
       ROUND(COUNTIF(deal_stage = 'Won') / (COUNTIF(deal_stage = 'Won') + COUNTIF(deal_stage = 'Lost')), 2) AS win_rate,
       RANK() OVER (ORDER BY SUM(close_value) DESC) AS rank_agent
FROM `portfolio-data-517310`.crm.opportunities
GROUP BY sales_agent
ORDER BY rank_agent;

-- 2.6 Performance by product
SELECT product,
       SUM(close_value) AS total_value,
       ROUND(COUNTIF(deal_stage = 'Won') / (COUNTIF(deal_stage = 'Won') + COUNTIF(deal_stage = 'Lost')), 2) AS win_rate,
       ROUND(AVG(CASE WHEN deal_stage = 'Won' THEN close_value END), 2) AS avg_value
FROM `portfolio-data-517310`.crm.opportunities
GROUP BY product
ORDER BY total_value DESC;

-- 2.7 Revenue and won deals by quarter
SELECT close_year,
       close_quarter,
       SUM(close_value) AS total_value,
       COUNTIF(deal_stage = 'Won') AS total_won
FROM `portfolio-data-517310`.crm.opportunities
WHERE close_date IS NOT NULL
GROUP BY close_year, close_quarter
ORDER BY close_year, close_quarter;

-- 2.8 Average sales cycle (won opportunities) by product
SELECT product,
       ROUND(AVG(CASE WHEN deal_stage = 'Won' THEN cycle_days END), 2) AS avg_cycle_days,
       COUNTIF(deal_stage = 'Won') AS total_won
FROM `portfolio-data-517310`.crm.opportunities
GROUP BY product
ORDER BY avg_cycle_days;

-- 2.9 Revenue and win rate by customer sector
SELECT sector,
       SUM(close_value) AS total_value,
       ROUND(COUNTIF(deal_stage = 'Won') / (COUNTIF(deal_stage = 'Won') + COUNTIF(deal_stage = 'Lost')), 2) AS win_rate
FROM `portfolio-data-517310`.crm.opportunities
WHERE sector IS NOT NULL
GROUP BY sector
ORDER BY total_value DESC;

-- 2.10 Sales agents below their team's average
WITH agent_total AS (
    SELECT manager,
           sales_agent,
           SUM(close_value) AS total_close_value
    FROM crm.opportunities
    GROUP BY manager, sales_agent
)
SELECT manager,
       sales_agent,
       total_close_value,
       AVG(total_close_value) OVER (PARTITION BY manager) AS team_avg
FROM agent_total
QUALIFY total_close_value < team_avg;
