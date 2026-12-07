# Retail Store Performance Benchmarking

This academic project compares sales growth from a simulated retail store with Stats NZ Retail Trade Survey benchmarks. I used Python, MySQL, and Power BI to assess store performance and identify which product categories warrant attention next quarter.

## Business questions

1. Is the store’s sales growth ahead of or behind the market benchmark?
2. Which product categories contribute most to store revenue, and how does their sales growth compare with the corresponding market benchmarks?
3. Which categories should the store prioritise next quarter based on their revenue share and sales growth relative to the market?

## Power BI dashboard

![Overall Benchmark dashboard showing store revenue, year-over-year growth, and the gap versus the market benchmark](PowerBI%20Dashboard%20Screenshots/Page%201_Overall%20Benchmark.png)

| Dashboard page | What it shows |
|---|---|
| [Overall Benchmark](PowerBI%20Dashboard%20Screenshots/Page%201_Overall%20Benchmark.png) | Compares the store’s sales growth with the market benchmark. |
| [Product Category Performance](PowerBI%20Dashboard%20Screenshots/Page%202_Product%20Category%20Performance.png) | Shows each category’s share of store revenue and its growth gap versus the benchmark. |
| [Next Quarter Action Plan](PowerBI%20Dashboard%20Screenshots/Page%203_Next%20Quarter%20Action%20Plan.png) | Suggests category priorities and shows sales breakdowns by channel and payment method. |

## Key finding

In 2024, the simulated store generated **$524,881 in revenue**. Its sales grew **6.83% year over year**, compared with **1.30%** for the market benchmark, a difference of **5.53 percentage points**.

## How I built it

1. **Python** — Cleaned and validated both datasets, mapped store product categories to Stats NZ retail categories, and aligned sales by quarter.
2. **MySQL** — Built a star schema with four dimension tables and two fact tables to support transaction-level analysis and quarterly benchmarking.
3. **Power BI** — Built a three-page interactive dashboard and used DAX measures to calculate revenue share, sales growth, and benchmark gaps.

## Data sources

- [Synthetic retail store transactions (Kaggle)](https://www.kaggle.com/code/reshmaharidhas/data-cleaning-eda-analysis-of-retail-store) — 11,971 transactions after cleaning.
- [Stats NZ Retail Trade Survey](https://www.stats.govt.nz/information-releases/retail-trade-survey-december-2025-quarter/) — national sales benchmarks for four retail categories mapped to the store’s product categories.

## Limitations

- The store data is synthetic, so the findings illustrate how a retailer could use market benchmarks to guide decisions.
- Stats NZ retail categories are broader than the store’s product categories. Differences in product mix can affect the comparison.
- The dashboard uses a 12% revenue-share threshold and the sales growth gap to suggest priorities. Managers should review these suggestions alongside margins, stock availability, and local conditions.

## Project files

- [Power BI dashboard (.pbix)](Retail%20Store%20Performance%20Benchmarking%20Dashboard.pbix)
- [Python ETL notebook](Jupyter%20Notebook.ipynb)
- [MySQL table creation script](SQL%20Schema/create_tables.sql)
- [Populated MySQL database dump](SQL%20Schema/retail_bi_dw.sql)
