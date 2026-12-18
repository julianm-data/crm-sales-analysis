# MavenTech — B2B Sales Pipeline Analysis

End-to-end analysis of a B2B sales CRM using **Python**, **SQL (BigQuery)** and **Power BI**.

## Context

MavenTech is a fictional company that sells computer hardware to large businesses. As a **Sales Operations analyst**, I analysed its CRM data (October 2016 – December 2017) to answer four questions from the Head of Sales:

1. How is each sales team performing compared to the others?
2. Are any sales agents falling behind?
3. Which products have the best win rates?
4. Are there any quarter-over-quarter trends?

## Data and tools

- **Dataset:** [CRM Sales Opportunities](https://mavenanalytics.io/data-playground/crm-sales-opportunities) (Maven Analytics, public domain) — 4 tables: `sales_pipeline` (8,800 opportunities), `accounts`, `products`, `sales_teams`.
- **Python (pandas):** exploration, cleaning, merging, feature creation.
- **SQL (BigQuery):** business questions (aggregations, CTE, window functions, `QUALIFY`).
- **Power BI:** 3-page interactive dashboard (DAX measures).

## Data cleaning

- **No duplicates** found.
- **Missing values are not errors:** empty `account`, `engage_date`, `close_date` and `close_value` only appear in open opportunities (Prospecting and Engaging). Every closed deal has an account; some open opportunities do not have one yet.
- **Inconsistent product name:** "GTXPro" in the pipeline vs "GTX Pro" in the products table — corrected so that the merge works.
- **Typo in sectors:** "technolgy" corrected to "technology" (in Power Query).
- **Dates** converted from text to date format.
- **New columns:** `cycle_days` (days between engagement and closing), `close_year`, `close_quarter`.
- The 4 tables were merged into one (`left` joins, so no opportunity was lost: 8,800 rows) and exported as `crm_clean.csv`.

## Key findings

**Overview:** 8,800 opportunities, 4,238 won, **≈ 10.0M** in revenue, **63% win rate**, average deal size **≈ 2,361**.

1. **Conversion does not explain the differences.** The win rate is almost the same across regional offices (63–64%), teams (62–64%), products (60–65%) and sectors (61–65%). Differences in revenue come from the **volume** of opportunities and the **value** of each deal.
2. **Dependence on one sales agent.** Darcel Schlecht generates ≈ 1.15M, about **51% of his team's revenue** (Melvin Marxen). He handles 747 opportunities, while the other 4 agents of the team handle between 239 and 345. All 4 are below the team average.
3. **Products.** GTX Pro is the best-balanced product: #1 in revenue (≈ 3.51M) and the shortest sales cycle (≈ 48 days). MG Special has the best win rate (65%) and many deals (793), but only ≈ 0.4% of revenue (average deal ≈ 55). GTK 500 is a niche premium product: very high average deal (≈ 26,700) but only 15 deals won.
4. **Agents falling behind have three different profiles:**
   - **Volume problem** — Wilburn Farren: high win rate (70%) but few opportunities.
   - **Deal size problem** — Versie Hillebrand: many deals (176) but a low average deal (≈ 1,066 vs 2,361).
   - **Conversion problem** — Lajuana Vencill: the lowest win rate of the group (55%).
5. **Sectors.** Retail generates the most revenue (≈ 1.87M), followed by technology (≈ 1.52M) and medical (≈ 1.36M).
6. **Quarterly trend.** Q1 2017 looks much lower (≈ 1.13M), but **it only includes March** (the first closed deals are dated 1 March 2017). The complete quarters are stable (Q2 ≈ 3.09M, Q3 ≈ 2.98M, Q4 ≈ 2.80M): there is no clear trend.

## Recommendations

1. **Rebalance the Melvin Marxen team** by redistributing leads, so that the team does not depend on one agent.
2. **Keep pushing GTX Pro**, the product with the best balance between revenue and sales cycle.
3. **A specific plan for the two lowest-performing teams:**
   - **Cara Losch** (≈ 1.13M): a **volume** problem (964 opportunities, the lowest). As the win rate is similar in all teams, more opportunities should mean more revenue.
   - **Dustin Brinkmann** (≈ 1.09M): a **deal size** problem (1,583 opportunities, but low revenue). Focus on higher-value products.
4. **Test a price increase on MG Special**: high win rate and many deals, but a very low average deal.
5. **Individual coaching:** more opportunities for Wilburn Farren, higher-value products for Versie Hillebrand (and check discounts), better-qualified leads for Lajuana Vencill.

**Additional finding:** 5 of the 35 sales agents have no opportunities in the CRM (one in each team except Dustin Brinkmann's). It is worth checking whether they are new hires.

## Dashboard

| Overview | Teams & Agents | Products & Sectors |
|---|---|---|
| ![Overview](images/overview.png) | ![Teams & Agents](images/teams_agents.png) | ![Products & Sectors](images/products_sectors.png) |

## Limitations

- The dataset is **fictional**: the win rate is very similar in every dimension, which is unusual in real data.
- Closed deals only cover March to December 2017, so a full year-over-year comparison is not possible.

## Repository structure

```
├── notebook/    Python notebook (exploration and cleaning)
├── sql/         SQL queries (BigQuery)
├── dashboard/   Power BI file (.pbix)
├── images/      Dashboard screenshots
└── README.md
```
