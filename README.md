# Ghana Cocoa Production Dashboard — Power BI Project

## 📊 Project Overview

This project presents an interactive Power BI dashboard analyzing historical cocoa production across regions in Ghana from **1960 to 2020**. The project demonstrates a full real-world analytics workflow — from raw source data collection to database modeling, querying, statistical analysis, and dashboard storytelling.

The dashboard transforms production records into actionable insights using SQL, Supabase, Excel, and Power BI.

---

## 🎯 Objectives

* Analyze cocoa production trends by year and by region
* Compare regional production contributions
* Identify minimum, maximum, and average production levels
* Apply descriptive statistics to understand distribution patterns
* Build an interactive, professional Power BI dashboard
* Practice an end-to-end analytics pipeline

---

## 🗂 Data Source

The original cocoa production records were obtained from:

**Ghana COCOBOD official data portal**
https://cocobod.gh/cocoa-purchases

The published tables were extracted and then restructured for analysis.

---

## 🛢 Data Engineering Process

To simulate a real production workflow, the raw source tables were **not used directly in Power BI**. Instead:

1. Source tables were collected from COCOBOD publications
2. Data was cleaned and standardized
3. Data was loaded into a **Supabase (PostgreSQL) database**
4. SQL queries were written to:

   * Normalize the structure
   * Reshape wide regional tables into row format
   * Align columns to analytics-ready schema
5. Final query outputs were exported for analytics and visualization

Final analytical table structure:

| crop_year | region | production |

This structure supports aggregation, grouping, filtering, and time-series analysis.

---

## 🧹 Data Preparation Steps

* Removed formatting artifacts from source tables
* Converted production fields to numeric
* Standardized region naming
* Handled missing and zero values
* Normalized multi-region columns into row-based records
* Converted crop year fields for proper sorting and grouping
* Validated totals using SQL aggregation checks

---

## 🛠 Tools Used

* **Supabase (PostgreSQL)** — data storage and SQL querying
* **SQL** — transformation and aggregation
* **Excel** — validation and descriptive statistics
* **Power BI** — dashboard design and visualization
* **DAX** — KPI and calculated measures

---

## 📐 Key Measures Created (DAX)

```DAX
Total Production = SUM(Table[production])

Average Production = AVERAGE(Table[production])

Maximum Production = MAX(Table[production])

Minimum Production = MIN(Table[production])

YearStart = VALUE(LEFT('Cocoa Production by Region and'[crop_year], 4 ))
```

Additional measures supported filtering, conditional formatting, and trend visuals.

---

## 📈 Dashboard Features

* Executive KPI cards:

  * Total Production
  * Average Production
  * Maximum Production
  * Minimum Production

* Regional production comparison (bar chart)

* Yearly production trend by region (line/area chart)

* Regional share distribution (donut chart)

* Region filter slicer

* Gradient visual theme and dark analytical layout

* Outlier awareness using distribution visuals

---

## 🔍 Descriptive Statistics Summary

Descriptive statistics were computed to understand production distribution:

* Mean production
* Median production
* Standard deviation
* Range
* Skewness (right-skewed distribution)
* Kurtosis (heavy-tailed distribution)
* Outlier presence confirmed using box-and-whisker analysis

This supports interpretation beyond simple totals.

---

## 📦 Project Structure

```
/data
  cleaned_cocoa_production.csv

/database
  supabase_schema.sql
  transformation_queries.sql

/powerbi
  cocoa_dashboard.pbix

/analysis
  descriptive_statistics.xlsx

README.md
```

---

## 🚀 How to Use

1. Open the `.pbix` file in Power BI Desktop
2. Load the cleaned dataset if prompted
3. Use the region slicer to filter
4. Explore year-over-year production trends
5. Review KPI cards and regional distribution

---

## 📌 Skills Demonstrated

* Real data sourcing from government publication
* Database loading and structuring (Supabase/PostgreSQL)
* SQL transformation and normalization
* Descriptive statistical analysis
* DAX measure creation
* Dashboard UX layout design
* Data quality validation

---

## 💬 Notes

This project was built as a practical portfolio exercise to demonstrate real-world data analyst workflow — from raw public data to structured insights and visual storytelling.

Feedback and suggestions are welcome.
