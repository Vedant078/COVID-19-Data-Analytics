use covid_analysis;
SELECT Location,date,total_cases,total_deaths FROM coviddeaths where continent is not null order by 1,2 DESC;

-- -- -- -- -- -- -- -- QUERIES -- -- -- -- -- -- -- -- 
-- Percentage_death calculation (total_cases vs total_deaths)
-- liklihood of dying 
SELECT
    Location,
    date,
    total_cases,
    total_deaths,
    (total_deaths / NULLIF(total_cases, 0)) * 100 AS Percentage_death
FROM coviddeaths
WHERE Location like '%India%'
ORDER BY 1,2;


-- Total Cases vs Population 
-- Shows what % population got COVID
SELECT  
    Location,
    date,
    total_cases,
    population,
    ROUND((total_cases / population) * 100,10) AS Percentage_population_infected
FROM coviddeaths
WHERE Location like '%India%'
ORDER BY 1,2;


-- countries with Highest infection rate as per the population size

SELECT  
    Location,
    MAX(total_cases) as HighestInfectionCount,
    population,
    MAX((total_cases / population)) * 100 AS Percentage_population_infected
FROM coviddeaths
GROUP BY Location,population
ORDER BY Percentage_population_infected DESC;

-- Showing countries with Highest death counts per population

SELECT
    Location,
    MAX(total_deaths) AS TotalDeathCount
FROM coviddeaths
WHERE continent is not null and TRIM(continent)!=''
GROUP BY Location
ORDER BY TotalDeathCount DESC;


-- GLOBAL NUMBERS

-- Date wise total cases, total deaths and death percentage
SELECT 
    date, SUM(new_cases) as TotalCases,SUM(new_deaths) as TotalDeaths, (SUM(new_deaths))/(SUM(new_cases))*100 as DeathPercentage
FROM coviddeaths
WHERE continent is not null 
GROUP BY date
ORDER BY 1,2 DESC;

-- overall Death percentage 
SELECT 
    SUM(new_cases) as TotalCases,SUM(new_deaths) as TotalDeaths, (SUM(new_deaths))/(SUM(new_cases))*100 as DeathPercentage
FROM coviddeaths
WHERE continent is not null and TRIM(continent)!='';


-- Vaccination ordered by date and location

SELECT dea.continent,dea.Location,dea.date,dea.population,vac.new_vaccinations,
SUM(vac.new_vaccinations) OVER (PARTITION BY dea.Location ORDER BY dea.Location, dea.date) as RollingCountOfVaccinations
FROM coviddeaths  dea
JOIN covidvaccinations  vac
on dea.Location = vac.location
AND dea.date = vac.date
where dea.continent is not NULL and TRIM(dea.continent)!=''
order by 2,3;

-- Population vs Vaccnination (percentage)

-- 1. Using CTE (Common Table Expression)

with PopvsVac(Continent,Location,Date,Population,New_Vaccination,RollingCountOfVaccination)
as(
    SELECT dea.continent,dea.Location,dea.date,dea.population,vac.new_vaccinations,
    SUM(vac.new_vaccinations) OVER (PARTITION BY dea.Location ORDER BY dea.Location, dea.date) as RollingCountOfVaccinations
    FROM coviddeaths  dea
    JOIN covidvaccinations  vac
    on dea.Location = vac.location
    AND dea.date = vac.date
    where dea.continent is not NULL and TRIM(dea.continent)!=''
)
SELECT *, (RollingCountOfVaccination/Population)*100 as PercentageVaccinated
from PopvsVac
LIMIT 1000;

-- 2. Temp Table for the same 
-- Temp tables persists till the session end i.e you can query them as many time you like unliKE CTE which perishes after single query session.
 DROP TEMPORARY TABLE IF EXISTS PercentPopulationVaccinated;

CREATE TEMPORARY TABLE PercentPopulationVaccinated (
    Continent VARCHAR(255),
    Location VARCHAR(255),
    Date DATE,
    Population BIGINT,
    New_Vaccination BIGINT,
    RollingCountOfVaccination BIGINT
);

INSERT INTO PercentPopulationVaccinated
SELECT dea.continent,dea.Location,dea.date,dea.population,vac.new_vaccinations,
    SUM(vac.new_vaccinations) OVER (PARTITION BY dea.Location ORDER BY dea.Location, dea.date) as RollingCountOfVaccinations
    FROM coviddeaths  dea
    JOIN covidvaccinations  vac
    on dea.Location = vac.location
    AND dea.date = vac.date
    where dea.continent is not NULL and TRIM(dea.continent)!='';


SELECT
    *,
    (RollingCountOfVaccination / NULLIF(Population, 0)) * 100 AS VaccinationPercentage
FROM PercentPopulationVaccinated
LIMIT 1000;



-- VIEWS 

-- 1. For % population Vaccninated 
CREATE VIEW PercentPopulationVaccinated AS
SELECT dea.continent,dea.Location,dea.date,dea.population,vac.new_vaccinations,
    SUM(vac.new_vaccinations) OVER (PARTITION BY dea.Location ORDER BY dea.Location, dea.date) as RollingCountOfVaccinations
    FROM coviddeaths  dea
    JOIN covidvaccinations  vac
    on dea.Location = vac.location
    AND dea.date = vac.date
    where dea.continent is not NULL and TRIM(dea.continent)!='';
 
-- 2. Total Deaths Country wise
CREATE VIEW CountrywiseDeaths AS
SELECT
    Location,
    MAX(total_deaths) AS TotalDeathCount
FROM coviddeaths
WHERE continent is not null and TRIM(continent)!=''
GROUP BY Location;

-- 3. View for Countries wit highest infection rate as per popuation 
CREATE VIEW countries_with_highest_infection_rate as
SELECT  
    Location,
    MAX(total_cases) as HighestInfectionCount,
    population,
    MAX((total_cases / population)) * 100 AS Percentage_population_infected
FROM coviddeaths
GROUP BY Location,population;

