-- Run once in a new database. Import data/layoffs.csv using MySQL Workbench
-- or LOAD DATA LOCAL INFILE with the absolute path on your machine.
CREATE DATABASE IF NOT EXISTS layoffs_project;
USE layoffs_project;
CREATE TABLE layoffs (
    company TEXT, location TEXT, industry TEXT,
    total_laid_off INT, percentage_laid_off DECIMAL(10,4),
    `date` VARCHAR(20), stage TEXT, country TEXT,
    funds_raised_millions DECIMAL(18,2)
);
-- Example import (change the path; local_infile must be enabled).
-- LOAD DATA LOCAL INFILE '/absolute/path/to/layoffs.csv'
-- INTO TABLE layoffs CHARACTER SET utf8mb4
-- FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
-- LINES TERMINATED BY '\r\n' IGNORE 1 LINES
-- (@company,@location,@industry,@total,@percentage,@date,@stage,@country,@funds)
-- SET company=@company, location=@location, industry=NULLIF(NULLIF(@industry,'NULL'),''),
-- total_laid_off=NULLIF(NULLIF(@total,'NULL'),''),
-- percentage_laid_off=NULLIF(NULLIF(@percentage,'NULL'),''),
-- `date`=NULLIF(NULLIF(@date,'NULL'),''), stage=NULLIF(@stage,'NULL'),
-- country=@country, funds_raised_millions=NULLIF(NULLIF(@funds,'NULL'),'');
