# 🧠 Stroke Mortality Analysis in the United States Using SQL

## Project Overview

This project explores stroke mortality patterns among U.S. adults using SQL and publicly available data from the Centers for Disease Control and Prevention (CDC). The objective was to investigate demographic and geographic differences in stroke mortality, assess data quality, and strengthen SQL skills by solving real-world analytical questions.

The analysis includes data exploration, missing data assessment, aggregation, ranking, conditional aggregation, subqueries, and interpretation of findings.

---

## Dataset

**Dataset:** Stroke Mortality Data Among US Adults (35+) by State/Territory and County (2023)

**Source:** Centers for Disease Control and Prevention (CDC)

This dataset contains age-adjusted stroke mortality rates among adults aged 35 years and older at the national, state, and county levels. Mortality rates are stratified by sex and race/ethnicity.

Dataset Link:

https://data.cdc.gov/Heart-Disease-Stroke-Prevention/Stroke-Mortality-Data-Among-US-Adults-35-by-State-/y5ii-knwc/about_data

---

# Repository Contents

| File | Description |
|------|-------------|
| **stroke_mortality_data.csv** | Original CDC dataset containing national, state, and county-level stroke mortality data. |
| **stroke_mortality.db** | SQLite database created from the CSV dataset. |
| **convert.py** | Python script used to import the CSV file into SQLite. |
| **stroke_mortality.sql** | Complete SQL script containing all exploratory analyses and queries used in this project. |
| **README.md** | Project overview, methodology, findings, and references. |

---

# Tools Used

- SQL (SQLite)
- DB Browser for SQLite
- Python
- Visual Studio Code
- Git & GitHub

---

# SQL Skills Demonstrated

- Data exploration
- Data cleaning
- Handling missing values
- Aggregate functions
- GROUP BY
- HAVING
- ORDER BY
- LIMIT
- CASE statements
- Conditional aggregation
- Subqueries
- Ranking
- Data interpretation

---

# Analytical Questions

This project investigates the following questions:

- How complete is the dataset?
- How much missing data exists at the national, state, and county levels?
- Which demographic groups have the highest stroke mortality?
- Do males or females have higher stroke mortality?
- Which racial/ethnic groups have the highest stroke mortality?
- Which states have the highest overall stroke mortality?
- Which counties have the highest overall stroke mortality?
- Which states have the highest stroke mortality among specific racial groups?
- Which states have the largest male–female difference in stroke mortality?
- Which racial/ethnic groups have the largest male–female difference?
- Which counties exceed the national overall stroke mortality rate?

---

# Key Findings

- The dataset contains **78,792 records** from **2023**.
- County-level data contained substantially more missing values than state and national data.
- At the national level, males had a higher overall stroke mortality rate than females.
- Black adults had the highest overall national stroke mortality among demographic groups with sufficiently complete data.
- Delaware had the highest overall stroke mortality among the 50 U.S. states.
- Sussex County, Delaware ranked among the counties with the highest reported overall stroke mortality.
- Several counties exceeded the national overall stroke mortality rate.
- Mortality estimates for Native Hawaiian or Other Pacific Islander populations should be interpreted cautiously because this subgroup contained a very high proportion of missing values.

---

# What I Learned

Through this project I gained experience in:

- Translating analytical questions into SQL queries.
- Selecting the appropriate level of aggregation for analysis.
- Understanding when to use GROUP BY versus simple filtering.
- Writing subqueries to compare local and national statistics.
- Using CASE statements for conditional aggregation.
- Investigating missing data before drawing conclusions.
- Interpreting analytical results while recognizing limitations in the data.

---

# Future Improvements

Future work for this project includes:

- Creating interactive Tableau dashboards.
- Building Power BI visualizations.
- Performing additional statistical analyses using Python (Pandas).
- Comparing stroke mortality trends across multiple years.
- Exploring relationships between stroke mortality and socioeconomic factors.

---

# References

Centers for Disease Control and Prevention (CDC).

**Stroke Mortality Data Among US Adults (35+) by State/Territory and County**

https://data.cdc.gov/Heart-Disease-Stroke-Prevention/Stroke-Mortality-Data-Among-US-Adults-35-by-State-/y5ii-knwc/about_data