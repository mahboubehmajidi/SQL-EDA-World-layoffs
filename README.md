# SQL Exploratory Data Analysis – World Layoffs

Exploratory analysis of tech layoffs from 2020–2023 in MySQL.

This project uses the cleaned table (⁠ layoffs_staging2 ⁠) from my data cleaning project:
[SQL Data Cleaning – World Layoffs](https://github.com/mahboubehmajidi/SQL-Data-cleaning-world-layoffs)

## What I analysed
-  ⁠Biggest layoffs and companies that shut down completely
- ⁠Total layoffs by company, industry, country, stage and year
-  ⁠Month-by-month rolling total of layoffs (CTE + window function)
-  ⁠Top 5 companies by layoffs each year (multiple CTEs + DENSE_RANK)
