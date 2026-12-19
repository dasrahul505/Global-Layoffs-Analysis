# Global Layoffs Analysis | MySQL & Tableau

An end-to-end data analytics portfolio project examining reported global layoffs from 2020 to 2023.

## Interactive dashboard

[View the Global Layoffs Dashboard on Tableau Public](https://public.tableau.com/shared/Y3XX6TX3B?:display_count=n&:origin=viz_share_link)

## Project workflow

1. Import the 2,361 raw records from [data/layoffs.csv](data/layoffs.csv).
2. Clean and standardize the data using staging tables, duplicate removal, date conversion and missing-value handling.
3. Explore company, industry, country and time-based trends using SQL aggregations, CTEs and window functions.
4. Visualize KPIs, monthly and cumulative trends, top companies and industries, and geographic distribution in Tableau.

## Dashboard highlights

| Metric | Value |
| --- | ---: |
| Reported layoffs | 383,659 |
| Companies affected | 1,628 |
| Countries affected | 51 |
| Industries affected | 30 |

- Reported layoffs accelerated in late 2022 and early 2023.
- Amazon recorded 18,150 layoffs across events, followed by Google (12,000) and Meta (11,000).
- The largest single reported event was Google (12,000).

These are dataset-level findings, not a complete census of global layoffs. Missing layoff counts are excluded from sums.

## Repository structure

- [setup.sql](setup.sql): database and raw data import setup.
- [data_cleaning.sql](data_cleaning.sql): staging, deduplication, standardization and cleaning.
- [data_exploration.sql](data_exploration.sql): exploratory analysis.
- [data/layoffs.csv](data/layoffs.csv): source dataset.

## Reproduce the analysis

Use MySQL 8+. Run setup.sql in a fresh database and follow its CSV import instructions, converting literal NULL values to SQL NULL. Run data_cleaning.sql once, then data_exploration.sql against the same database (layoffs_project). The cleaned table is layoffs_staging2. Do not rerun cleaning on an existing staging table without a backup.

Prior independent CSV checks identified 5 exact duplicates and 1,995 records after deduplication and exclusion of events missing both layoff metrics. SQL execution and dashboard figures should be verified against the actual cleaned table.

**Known SQL issue:** The original annual DENSE_RANK queries omit ORDER BY sum_total_laid_off DESC inside OVER; add it to both ranking windows before running those queries. Original scripts are preserved in this consolidation.

## Skills

MySQL, data cleaning, exploratory data analysis, CTEs, window functions, data validation, Tableau, calculated fields, FIXED LOD expressions and dashboard design.

## Credit

Learning project based on Alex The Analyst's SQL data cleaning and exploratory data analysis tutorials and the supplied layoffs dataset. Original exploration repository: [SQL-Data-Exploration](https://github.com/dasrahul505/SQL-Data-Exploration).
