# Global Layoffs | SQL Data Cleaning

A MySQL portfolio project that prepares a global layoffs dataset for analysis while preserving the raw source table.

## Workflow
1. Import the 2,361 source records from `data/layoffs.csv`.
2. Use ROW_NUMBER to identify and remove exact duplicates.
3. Standardize company, industry and country labels.
4. Convert date strings to DATE.
5. Fill missing industries only when the company has one known industry.
6. Remove records with neither a layoff count nor a percentage.
7. Validate row counts and preserve remaining unknown values.

## Run locally
Use MySQL 8+ and run `setup.sql` in a fresh database. Follow its CSV import example (literal NULL values must become SQL NULL), then execute `data_cleaning.sql` once. The cleaned table is `layoffs_staging2`. The original table is untouched. Do not rerun on an existing staging table without backing it up or choosing a new staging name.

## Validation
Independent checks of the supplied CSV found 2,361 raw records, 5 exact duplicate records, and 1,995 remaining records after excluding events with neither layoff metric. SQL execution should be verified locally.

## Skills
MySQL, staging tables, window functions, self-join based data enrichment, data type conversion and quality checks.

## Credit
Learning project based on Alex The Analyst's SQL data cleaning tutorial and the supplied layoffs dataset.
