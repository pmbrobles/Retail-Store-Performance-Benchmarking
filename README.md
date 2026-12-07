# Retail Store Performance Benchmarking

This academic project compares sales growth from a simulated retail store with Stats NZ Retail Trade Survey benchmarks. I used Python, MySQL, and Power BI to assess overall performance, identify gaps by product category, and recommend priorities for the next quarter.

## Dashboard

![Overall Benchmark dashboard showing store revenue and sales growth against Stats NZ benchmarks](images/overall-benchmark.png)

| Page | What it shows |
|---|---|
| Overall Benchmark | Store revenue, year-over-year sales growth, and the gap versus the market benchmark |
| [Product Category Performance](images/product-category-performance.png) | Each category’s share of store revenue and sales growth compared with its market benchmark |
| [Next Quarter Action Plan](images/next-quarter-action-plan.png) | Category priorities based on revenue share and the growth gap, with breakdowns by sales channel and payment method |

## Key finding

In 2024, the simulated store generated **$524,881 in revenue**. Sales grew **6.83% year over year**, compared with **1.30%** for the market benchmark, a difference of **5.53 percentage points**.

## How I built it

1. **Python** — Cleaned and validated both datasets, mapped store product categories to Stats NZ retail categories, and aligned the data by quarter.
2. **MySQL** — Built a star schema with four dimension tables and two fact tables to support transaction analysis and quarterly benchmarking.
3. **Power BI** — Created a three-page dashboard with DAX measures for revenue share, sales growth, and benchmark gaps.

## Data sources

- [Synthetic retail store transactions (Kaggle)](https://www.kaggle.com/code/reshmaharidhas/data-cleaning-eda-analysis-of-retail-store) — 11,971 transactions after cleaning.
- [Stats NZ Retail Trade Survey](https://www.stats.govt.nz/information-releases/retail-trade-survey-december-2025-quarter/) — national sales benchmarks for four retail categories mapped to the store’s product categories.

## Limitations

- **Synthetic store data.** The results illustrate how a retailer could use market benchmarks in a simulated scenario.
- **Category mapping.** Store product categories were matched to broader Stats NZ categories, so differences in product mix can affect comparability.
- **Recommendation rules.** The dashboard uses a 12% revenue-share threshold and the growth gap to suggest priorities. Managers should also consider margins, stock availability, and local conditions before acting.

## Project files

- [Power BI dashboard (.pbix)](retail-store-performance-benchmarking.pbix)
- [Python ETL notebook](retail_etl_pipeline.ipynb)
- [MySQL table creation script](create_tables.sql)

To run the ETL notebook, place the source CSVs in the notebook’s working directory as `retailstore_raw.csv` and `retailtrade_raw.csv`. Create the `retail_bi_dw` database in MySQL and enter your local MySQL password when prompted.
