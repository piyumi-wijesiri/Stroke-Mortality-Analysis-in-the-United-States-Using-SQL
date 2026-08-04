-- Show me first 30 rows

SELECT *
FROM stroke_data
LIMIT 30;


--Total data values

SELECT COUNT(*)
FROM stroke_data;

-- How many missing Data_Value records?
SELECT COUNT(*)
FROM stroke_data
WHERE Data_Value IS NULL;

-- How many Data_Value records?

SELECT COUNT(*)
FROM stroke_data
WHERE Data_Value IS NOT NULL;

-- How many missing Data_Value records are there at each GeographicLevel?

SELECT GeographicLevel, COUNT(*)
FROM stroke_data
WHERE Data_Value IS NULL
GROUP BY GeographicLevel;

-- How many distinct GeographicLevels?

SELECT DISTINCT GeographicLevel
FROM stroke_data;

--How many records belong to each GeographicLevel?

SELECT GeographicLevel, COUNT(*)
FROM stroke_data
GROUP BY GeographicLevel;

-- Calculate the missing percentage for each GeographicLevel?

SELECT GeographicLevel, COUNT(*) AS Total_records, SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END) AS Missing_Values, ROUND((SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END)*100.0)/COUNT(*),2) AS Missing_percentage
FROM stroke_data
GROUP BY GeographicLevel;


SELECT Year, Stratification1, Stratification2, LocationDesc, Data_Value
FROM stroke_data
WHERE GeographicLevel = 'Nation';


-- Which years are present?
SELECT DISTINCT Year
FROM stroke_data;

-- Are any Year values missing?

SELECT COUNT(*) AS Missing_years
FROM stroke_data
WHERE Year IS NULL;

--For county records only, how many total records and how many have missing Data_Value?

SELECT COUNT(*) AS Total_records, SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END) AS Missing_Values, ROUND((SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END)*100.0)/COUNT(*),2) AS Missing_percentage
FROM stroke_data
WHERE GeographicLevel = 'County';

--Are certain states responsible for most of the missing county data?


SELECT LocationAbbr, LocationDesc, COUNT(*) AS Total_Records, SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END) AS Missing_Values, ROUND((SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END)*100.0)/COUNT(*),2) AS Missing_percentage
FROM stroke_data
WHERE GeographicLevel = 'County'
GROUP BY LocationAbbr, LocationDesc;

SELECT LocationAbbr, COUNT(*) AS number_of_counties, ROUND(AVG(Missing_percentage),2) AS Avg_Missing_percentage
FROM (SELECT LocationAbbr, LocationDesc, COUNT(*) AS Total_Records, SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END) AS Missing_Values, ROUND((SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END)*100.0)/COUNT(*),2) AS Missing_percentage
FROM stroke_data
WHERE GeographicLevel = 'County'
GROUP BY LocationAbbr, LocationDesc) AS county_missing
GROUP BY LocationAbbr
ORDER BY Avg_Missing_percentage DESC;

--Which demographic groups have the highest stroke mortality?

--Are males or females higher?

SELECT Stratification1, AVG(Data_Value)
FROM stroke_data
WHERE Data_Value IS NOT NULL
AND Stratification1 <> 'Overall'
AND Stratification2 = 'Overall'
GROUP BY Stratification1;

--Which race has the highest mortality?

SELECT Stratification2, AVG(Data_Value)
FROM stroke_data
WHERE Data_Value IS NOT NULL
AND Stratification2 <> 'Overall'
AND Stratification1 = 'Overall'
GROUP BY Stratification2
ORDER BY AVG(Data_Value) DESC;

--Which race has the highest missing percentage?

SELECT Stratification2, SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END) AS Missing_Values, ROUND((SUM(
    CASE 
        WHEN Data_Value IS NULL THEN 1 
        ELSE 0 
    END)*100.0)/COUNT(*),2) AS Missing_percentage
FROM stroke_data
WHERE  Stratification2 <> 'Overall'
GROUP BY Stratification2
ORDER BY Missing_percentage DESC;

--Which states have the highest average Data_Value?

SELECT LocationAbbr,LocationDesc, AVG(Data_Value)
FROM stroke_data
WHERE Data_Value IS NOT NULL
AND Stratification1 = 'Overall'
AND Stratification2 = 'Overall'
AND GeographicLevel = 'State'
GROUP BY LocationAbbr,LocationDesc
ORDER BY AVG(Data_Value) DESC;


--Top 10 counties with highest stroke mortality

SELECT LocationDesc,LocationAbbr, Data_Value AS Stroke_Mortality
FROM stroke_data
WHERE GeographicLevel = 'County'
AND Stratification1 = 'Overall'
AND Stratification2 = 'Overall'
AND Data_Value IS NOT NULL
GROUP BY LocationAbbr, LocationDesc
ORDER BY Data_Value DESC
LIMIT 10;


--Which states have the highest mortality among Black adults?

SELECT LocationAbbr,
       LocationDesc,
       Data_Value AS Black_Stroke_Mortality
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'Black'
  AND Data_Value IS NOT NULL
ORDER BY Black_Stroke_Mortality DESC
LIMIT 10;


--Which states have the largest male–female difference?

SELECT LocationAbbr,
       LocationDesc,
       Male,
       Female,
       Male - Female AS Difference
FROM (
    SELECT LocationAbbr,
           LocationDesc,

           MAX(
               CASE
                   WHEN Stratification1 = 'Male'
                   THEN Data_Value
               END
           ) AS Male,

           MAX(
               CASE
                   WHEN Stratification1 = 'Female'
                   THEN Data_Value
               END
           ) AS Female

    FROM stroke_data

    WHERE GeographicLevel = 'State'
      AND Stratification2 = 'Overall'
      AND Data_Value IS NOT NULL

    GROUP BY LocationAbbr, LocationDesc
) AS sex_comparison

ORDER BY Difference DESC;


--Which states have the largest male–female difference among "Black" adults?

SELECT LocationAbbr,
       LocationDesc,
       Male,
       Female,
       Male - Female AS Difference
FROM (
    SELECT LocationAbbr,
           LocationDesc,

           MAX(
               CASE
                   WHEN Stratification1 = 'Male'
                   THEN CAST(Data_Value AS REAL)
               END
           ) AS Male,

           MAX(
               CASE
                   WHEN Stratification1 = 'Female'
                   THEN CAST(Data_Value AS REAL)
               END
           ) AS Female

    FROM stroke_data

    WHERE GeographicLevel = 'State'
      AND Stratification2 = 'Black'
      AND Data_Value IS NOT NULL

    GROUP BY LocationAbbr, LocationDesc
) AS sex_comparison

ORDER BY Difference DESC;


--Which race has the largest male–female gap?
SELECT Race,
       Male,
       Female,
       ROUND(Male - Female,3) AS Difference
FROM (


SELECT Stratification2 AS Race,

           MAX(
               CASE
                   WHEN Stratification1 = 'Male'
                   THEN CAST(Data_Value AS REAL)
               END
           ) AS Male,

           MAX(
               CASE
                   WHEN Stratification1 = 'Female'
                   THEN CAST(Data_Value AS REAL)
               END
           ) AS Female

    FROM stroke_data

    WHERE GeographicLevel = 'Nation'
      AND Stratification2 <> 'Overall'
      AND Data_Value IS NOT NULL

    GROUP BY Race
    ) AS Race_comparison
    ORDER BY Difference DESC;

--Which race has the highest variation across states?

SELECT Stratification2 AS Race,
       MAX(CAST(Data_Value AS REAL)) AS Highest_State_Value,
       MIN(CAST(Data_Value AS REAL)) AS Lowest_State_Value,
       ROUND(MAX(CAST(Data_Value AS REAL)) - MIN(CAST(Data_Value AS REAL)), 1) AS Range
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Overall'
  AND Stratification2 <> 'Overall'
  AND Data_Value IS NOT NULL
GROUP BY Stratification2
ORDER BY Range DESC;


--Which states have the highest overall stroke mortality in males?

SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS Male_Stroke_Mortality 
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Male'
  AND Stratification2 = 'Overall'
  AND Data_Value IS NOT NULL
ORDER BY Male_Stroke_Mortality DESC
LIMIT 10;


--Which states have the highest overall stroke mortality in females?

SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS Female_Stroke_Mortality 
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Female'
  AND Stratification2 = 'Overall'
  AND Data_Value IS NOT NULL
ORDER BY Female_Stroke_Mortality DESC
LIMIT 10;

--Which states have the highest overall stroke mortality in white people?

SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS Stroke_Mortality_in_white_people
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'White'
  AND Data_Value IS NOT NULL
ORDER BY Stroke_Mortality_in_white_people DESC
LIMIT 10;


--Which states have the highest overall stroke mortality in black people?

SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS Stroke_Mortality_in_black_people
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'Black'
  AND Data_Value IS NOT NULL
ORDER BY Stroke_Mortality_in_black_people DESC
LIMIT 10;


--Which states have the highest overall stroke mortality in Hispanic people?

SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS Stroke_Mortality_in_Hispanic_people
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'Hispanic'
  AND Data_Value IS NOT NULL
ORDER BY Stroke_Mortality_in_Hispanic_people DESC
LIMIT 10;

--Which states have the highest overall stroke mortality in Native Hawaiian or Other Pacific Islander people?

SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS Stroke_Mortality_in_Native_Hawaiian_Pacific_Islander_people
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'Native Hawaiian or Other Pacific Islander'
  AND Data_Value IS NOT NULL
ORDER BY Stroke_Mortality_in_Native_Hawaiian_Pacific_Islander_people DESC
LIMIT 10;

--Which states have the highest overall stroke mortality in Asian people?

SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS Stroke_Mortality_in_Asian_people
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'Asian'
  AND Data_Value IS NOT NULL
ORDER BY Stroke_Mortality_in_Asian_people DESC
LIMIT 10;

--Which states have the highest overall stroke mortality in Native people?

SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS Stroke_Mortality_in_native_people
FROM stroke_data
WHERE GeographicLevel = 'State'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'American Indian or Alaska Native'
  AND Data_Value IS NOT NULL
ORDER BY Stroke_Mortality_in_native_people DESC
LIMIT 10;

--Which counties exceed the national stroke mortality?


SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS County_Stroke_Mortality
FROM stroke_data
WHERE Data_Value IS NOT NULL
  AND GeographicLevel = 'County'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'Overall'
  AND CAST(Data_Value AS REAL) > (
      SELECT CAST(Data_Value AS REAL)
      FROM stroke_data
      WHERE Data_Value IS NOT NULL
        AND GeographicLevel = 'Nation'
        AND Stratification1 = 'Overall'
        AND Stratification2 = 'Overall'
  )
ORDER BY County_Stroke_Mortality DESC;


--Counties below the national average

SELECT LocationAbbr,
       LocationDesc,
       CAST(Data_Value AS REAL) AS County_Stroke_Mortality
FROM stroke_data
WHERE Data_Value IS NOT NULL
  AND GeographicLevel = 'County'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'Overall'
  AND CAST(Data_Value AS REAL) < (
      SELECT CAST(Data_Value AS REAL)
      FROM stroke_data
      WHERE Data_Value IS NOT NULL
        AND GeographicLevel = 'Nation'
        AND Stratification1 = 'Overall'
        AND Stratification2 = 'Overall'
  )
ORDER BY County_Stroke_Mortality DESC;


--Compare state average vs county average
--| State | State value | Average county | Difference |

WITH State_values AS (SELECT LocationAbbr, CAST(Data_Value AS REAL) AS State_value
FROM stroke_data
WHERE Data_Value IS NOT NULL
  AND GeographicLevel = 'State'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'Overall'), County_averages AS (SELECT LocationAbbr, ROUND(AVG(CAST(Data_Value AS REAL)),2) AS County_average 
FROM stroke_data
WHERE Data_Value IS NOT NULL
  AND GeographicLevel = 'County'
  AND Stratification1 = 'Overall'
  AND Stratification2 = 'Overall'
GROUP BY LocationAbbr)

SELECT
    State_values.LocationAbbr AS State,
    State_values.State_value,
    County_averages.County_average,
    ROUND(State_values.State_value - County_averages.County_average, 2) AS Difference
FROM state_values 
JOIN county_averages 
    ON State_values.LocationAbbr = County_averages.LocationAbbr
ORDER BY Difference DESC;


--Which race has the least missing data?

SELECT
    Stratification2 AS Race,
    COUNT(*) AS Total_Records,
    SUM(CASE
            WHEN Data_Value IS NULL THEN 1
            ELSE 0
        END) AS Missing_Records, 
        ROUND(100.0 * SUM(CASE WHEN Data_Value IS NULL THEN 1
                                ELSE 0
                                END) / COUNT(*),2) AS Missing_Percentage
FROM stroke_data
WHERE Stratification2 <> 'Overall'
AND Stratification1 = 'Overall'
GROUP BY Stratification2;

--Which states have the most complete data?

SELECT
    LocationAbbr,
    LocationDesc,
    COUNT(*) AS Total_Records,
    COUNT(Data_Value) AS Complete_Records,

    ROUND(
        100.0 * COUNT(Data_Value) / COUNT(*),
        2
    ) AS Complete_Data_Percentage

FROM stroke_data
WHERE GeographicLevel = 'State'
GROUP BY LocationAbbr, LocationDesc
ORDER BY Complete_Data_Percentage DESC;


--Rank states WITH stroke mortality 

SELECT LocationAbbr,
    LocationDesc, CAST(Data_Value AS REAL) AS State_Stroke_Mortality, RANK() OVER(ORDER BY CAST(Data_Value AS REAL) DESC) AS Rank
FROM stroke_data
WHERE GeographicLevel = 'State'
AND Stratification2 = 'Overall'
AND Stratification1 = 'Overall';










