# COVID-19 Data Analysis using SQL

## Project Overview
This project explores global COVID-19 data using MySQL to analyse cases, deaths, infection rates, and vaccination progress across different countries.

The objective is to use SQL queries to identify trends, calculate important metrics, and derive insights from COVID-19 datasets.

## Tools Used
- MySQL
- MySQL Workbench
- DBeaver

## Dataset
The project uses two datasets:

- **CovidDeaths:** Contains information about COVID-19 cases, deaths, population, and other related metrics.
- **CovidVaccinations:** Contains information about COVID-19 testing and vaccination progress.

The datasets are stored locally and are not included in this repository.

## SQL Concepts Implemented

- SELECT, WHERE and ORDER BY
- Aggregate Functions (SUM, MAX)
- GROUP BY
- Joins
- Window Functions
- Common Table Expressions (CTEs)
- Temporary Tables
- Views
- NULL handling
- Mathematical calculations and percentage analysis

## Analysis Performed

1. **Percentage of Deaths:** Analysed the likelihood of dying after contracting COVID-19.
2. **Cases vs Population:** Calculated the percentage of the population infected.
3. **Highest Infection Rates:** Identified countries with the highest infection rates relative to their population.
4. **Highest Death Counts:** Compared total COVID-19 deaths across countries.
5. **Global Numbers:** Analysed worldwide COVID-19 cases, deaths, and death percentages.
6. **Rolling Vaccination Count:** Used window functions to calculate cumulative vaccination doses over time.
7. **Population vs Vaccination:** Examined vaccination progress relative to population using CTEs and temporary tables.

## Project Structure

```text
COVID-SQL-Analysis/
│
├── Dataset/
├── SQL/
│   └── 01_exploratory_analysis.sql
│
├── README.md
└── .gitignore
```

## Project Status

**Exploratory SQL Analysis — Completed**

This repository focuses on exploring and analysing COVID-19 data using SQL.