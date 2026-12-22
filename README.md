# UK Road Accident Report Dashboard (2021–2022)

An end-to-end data analytics project analyzing UK road accidents across **2021 and 2022** using **Excel, Python libraries, PostgreSQL, and Power BI**. The original single-table dataset was restructured into a **star schema with the help of Gemini** for cleaner modeling, faster SQL querying, and interactive reporting.

<img width="693" height="577" alt="UK Road Accident Dashboard" src=https://github.com/karthick894/Uk-Road-Accidents-Analysis-Dashboard/blob/main/Dashboard/Dashboard%20overview.png>

## Objective
* **Track Year-over-Year Trends:** Measure total road accidents, fatalities, and casualties across `2021` and `2022` to understand overall changes.
* **Compare Urban vs. Rural Patterns:** Enable quick filtering to see how accident volume and top local authorities shift by area type.
* **Identify High-Risk Factors:** Highlight which vehicle types, light conditions, severity levels, and days of the week account for the most incidents.
* **Build a Scalable Portfolio Dashboard:** Demonstrate an end-to-end workflow from raw single-table data to a normalized star schema with dynamic DAX measures.

## Tech Stack
* **Excel:** Initial data inspection and formatting checks.
* **Python Libraries:** Data cleaning, transformation, and preparation.
* **PostgreSQL:** Relational database storage and SQL querying.
* **Gemini (AI Assistance):** Helped design the split from a single flat table into a star schema and refine DAX logic.
* **Power BI:** Star-schema modeling, DAX measures/calculated columns, custom JSON theme (`Lavender-Violet-Cyan`), and dashboard visualization.

## Star Schema Data Model
* **Fact Table:** `Fact_Accidents`
* **Dimension Tables:** `Dim_Date`, `Dim_Location`, `Dim_Vehicle`, `Dim_Environment`, `Dim_Road`, `Dim_Severity`

## Key Metrics (KPIs)
* **Total Accidents:** `308K`
* **Previous Year Total Accidents:** `164K` (displays `0` when `2021` is selected)
* **Share of Total Accidents:** Dynamic percentage relative to the total dataset as filters/visuals are selected
* **Fatalities (Died People):** `4K`
* **Total Casualties (Injured People):** `418K`

## Dashboard Visuals & Filters
* **Slicers:** `Year` (`2021`, `2022`) and Area (`Rural`, `Urban`)
* **Accidents by Light Condition:** Daylight vs. Dark (Donut chart)
* **Accidents 2021 vs 2022:** Monthly trend comparison (Line chart)
* **Accidents by Severity:** Slight, Serious, and Fatal (Bar chart)
* **Accidents by Vehicle:** Car, Motorcycle, Van, Bus, and Others (Bar chart)
* **Top 5 Local Authorities by Accidents:** Highlights top accident-prone districts (Donut chart)
* **Accidents by Day of Week:** Daily accident distribution (Column chart)

## Data Cleanup & Grouping (DAX)
* **`Vehicle_Group` (`Dim_Vehicle`):** `Car`, `Motorcycle`, `Van`, `Bus`, `others`
* **`Light_Condition_Group` (`Dim_Environment`):** `Daylight`, `Dark`
* **`Road_Surface_Group` (`Dim_Road`):** `dry`, `wet`, `snow`, `others`

## How to Open This Project
1. Download `UK_Road_Accidents_2021_2022.pbix` from this repository.
2. Open it in **Power BI Desktop**.
3. Use the **2021**, **2022**, **Rural**, and **Urban** slicer buttons to explore the data.
