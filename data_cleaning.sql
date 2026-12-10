-- Global layoffs: data cleaning (MySQL 8+)
-- Import the CSV into layoffs_project.layoffs before running this script.
-- The source table is preserved. Run on a fresh staging table.
USE layoffs_project;

-- 1. Copy the raw records and identify exact duplicates.
CREATE TABLE layoffs_staging2 AS
SELECT l.*, ROW_NUMBER() OVER (
    PARTITION BY company, location, industry, total_laid_off,
                 percentage_laid_off, `date`, stage, country, funds_raised_millions
) AS row_num
FROM layoffs AS l;

SELECT * FROM layoffs_staging2 WHERE row_num > 1;
DELETE FROM layoffs_staging2 WHERE row_num > 1;

-- 2. Standardize company, industry and country labels.
UPDATE layoffs_staging2 SET company = TRIM(company);
UPDATE layoffs_staging2 SET industry = 'Crypto' WHERE industry LIKE 'Crypto%';
UPDATE layoffs_staging2 SET country = 'United States' WHERE country LIKE 'United States%';

-- 3. Convert the source date strings to MySQL DATE values.
UPDATE layoffs_staging2 SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');
ALTER TABLE layoffs_staging2 MODIFY COLUMN `date` DATE;

-- 4. Normalize missing industries and fill only unambiguous company matches.
UPDATE layoffs_staging2 SET industry = NULL WHERE TRIM(industry) = '';
CREATE TEMPORARY TABLE known_industries AS
SELECT company, MIN(industry) AS industry
FROM layoffs_staging2
WHERE industry IS NOT NULL
GROUP BY company
HAVING COUNT(DISTINCT industry) = 1;

UPDATE layoffs_staging2 AS t1
JOIN known_industries AS t2 ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL;
DROP TEMPORARY TABLE known_industries;

-- 5. Remove events lacking both measures of layoff magnitude.
-- Retain other missing values; unknown does not mean zero.
DELETE FROM layoffs_staging2
WHERE total_laid_off IS NULL AND percentage_laid_off IS NULL;

-- 6. Remove the helper column and validate the result.
ALTER TABLE layoffs_staging2 DROP COLUMN row_num;
SELECT COUNT(*) AS raw_rows FROM layoffs;
SELECT COUNT(*) AS cleaned_rows FROM layoffs_staging2;
SELECT COUNT(*) AS unusable_rows FROM layoffs_staging2
WHERE total_laid_off IS NULL AND percentage_laid_off IS NULL;
DESCRIBE layoffs_staging2;
