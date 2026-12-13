-- Exploratory Data Analysis


SELECT *
from layoffs_staging2;

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
from layoffs_staging2;

SELECT *
from layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;

SELECT company, SUM(total_laid_off)
from layoffs_staging2
group by company
ORDER BY 2 DESC;

SELECT MIN(`date`), MAX(`date`)
from layoffs_staging2;

SELECT country, SUM(total_laid_off)
from layoffs_staging2
group by country
ORDER BY 2 DESC;

SELECT YEAR(`date`), SUM(total_laid_off)
from layoffs_staging2
group by YEAR(`date`)
ORDER BY 1 DESC;

SELECT stage, SUM(total_laid_off)
from layoffs_staging2
group by stage
ORDER BY 2 DESC;

SELECT company, AVG(percentage_laid_off)
from layoffs_staging2
group by company
ORDER BY 2 DESC;

SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off)
from layoffs_staging2
WHERE SUBSTRING(`date`,1,7)IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
;


WITH Rolling_total AS
(
SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off) AS total_off
from layoffs_staging2
WHERE SUBSTRING(`date`,1,7)IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
 )
SELECT `MONTH`, total_off,
SUM(total_off) OVER(ORDER BY `MONTH`) AS rolling_total
FROM Rolling_total;


SELECT company, SUM(total_laid_off)
from layoffs_staging2
group by company
ORDER BY 2 DESC;

SELECT company, YEAR(`date`), SUM(total_laid_off)
from layoffs_staging2
group by company,YEAR(`date`)
ORDER BY 3 DESC;

WITH company_year (company, years, total_laid_off) AS
(
SELECT company, YEAR(`date`), SUM(total_laid_off)
from layoffs_staging2
group by company,YEAR(`date`)
), company_year_rank AS
(select *, 
DENSE_RANK() OVER(partition by years ORDER BY total_laid_off DESC) AS Ranking
from company_year
WHERE years IS NOT NULL
)
SELECT *
FROM company_year_rank
WHERE Ranking <=5
;




































































































































































































































































