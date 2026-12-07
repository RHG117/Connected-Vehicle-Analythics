# Connected Vehicle Data Analytics

### DTC Analysis, Vehicle Telemetry, Warranty Trends, and Root Cause Investigation

![Python](https://img.shields.io/badge/Python-3.12-blue)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL-336791)
![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-150458)
![Data](https://img.shields.io/badge/Data-Synthetic-lightgrey)

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Business Objectives](#2-business-objectives)
3. [Dataset Description](#3-dataset-description)
4. [Tools and Technologies](#4-tools-and-technologies)
5. [Methodology](#5-methodology)
6. [Key Findings](#6-key-findings)
7. [Engineering Recommendations](#7-engineering-recommendations)
8. [Project Limitations](#8-project-limitations)
9. [Repository Structure](#9-repository-structure)
10. [How to Reproduce the Analysis](#10-how-to-reproduce-the-analysis)
11. [Final Objective](#11-final-objective)

## 1. Project Overview

This project simulates a Connected Vehicle Quality Analytics workflow using synthetic automotive data.

The objective is to analyze Diagnostic Trouble Code (DTC) events, vehicle telemetry, and repair records to identify potential quality concerns, investigate failure patterns, evaluate warranty impact, and generate actionable engineering recommendations.

The project combines SQL, Python, Pandas, and PostgreSQL to demonstrate how automotive engineering knowledge and data analytics can support proactive vehicle quality monitoring and decision-making.

> **Important:** This project uses synthetic data created for educational and portfolio purposes. It does not contain real OEM, manufacturer, customer, or vehicle information.

## 2. Business Objectives

The analysis addresses the following questions:

- Which DTCs occur most frequently, and which vehicle systems are most affected?
- Are certain vehicle models, model years, or regions showing different DTC patterns?
- Which DTCs show significant changes in monthly occurrence?
- What operating conditions can be observed in vehicle telemetry associated with selected DTCs?
- Which DTCs generate the highest warranty costs?
- How long does it take for a repair record to be generated after an associated DTC event?
- Which DTCs have the highest percentage and number of cases without a confirmed root cause?
- What additional engineering investigations could help identify potential failure mechanisms?

## 3. Dataset Description

The project uses five relational tables stored in PostgreSQL.

| Table | Records | Description |
|---|---:|---|
| `vehicles` | 1,200 | Vehicle identification, model, model year, production plant, region, and odometer |
| `dtc_catalog` | 15 | DTC definitions, descriptions, and vehicle system classification |
| `dtc_events` | 18,500 | Diagnostic trouble code events associated with vehicles |
| `telemetry` | 18,500 | Vehicle operating parameters associated with DTC events |
| `repair_records` | 6,324 | Repair history, service actions, labor hours, warranty costs, and root cause information |
| **Total** | **44,539** | **Records across all five tables** |

The database consists of five relational tables connected through primary and foreign keys, linking vehicle information, diagnostic events, telemetry data, and repair records.

![Connected Vehicle Analytics ERD](ERD%20Relation%20diagram.png)
### Main Data Fields

**Vehicle information**
- Vehicle ID and VIN
- Model and model year
- Build plant and region
- In-service date
- Current odometer

**DTC information**
- DTC code and description
- Vehicle system
- Diagnostic event date
- Event-related vehicle information

**Telemetry**
- Ambient temperature
- Battery voltage
- Vehicle speed
- Engine RPM
- Coolant temperature
- Trip duration
- Engine load

**Repair information**
- Related DTC event
- Repair date
- Repair category
- Service action
- Root cause information
- Repair status
- Labor hours
- Warranty cost

## 4. Tools and Technologies

| Tool | Application |
|---|---|
| PostgreSQL | Relational database management |
| SQL | Data extraction, filtering, aggregation, and analysis |
| Python | Data analysis and processing |
| Pandas | Data cleaning, transformation, merging, and exploratory analysis |
| SQLAlchemy | Database connection between Python and PostgreSQL |
| Jupyter Notebook | Interactive analysis and documentation |
| GitHub | Project versioning and portfolio presentation |

## 5. Methodology

The project follows a structured data analytics workflow.

### Step 1. Database Preparation and Data Extraction

- Created a relational PostgreSQL database.
- Loaded five interconnected tables.
- Used SQL queries to retrieve and explore the data.
- Connected PostgreSQL to Python using SQLAlchemy.
- Loaded database records into Pandas DataFrames.

### Step 2. Data Quality Assessment

Performed initial data validation:

- Checked missing values.
- Identified duplicate records.
- Reviewed data types and converted date fields.
- Validated primary keys.
- Checked relationships between tables and unmatched foreign keys.

The initial validation identified no missing values, duplicate rows, or unmatched records in the evaluated tables and relationships.

### Step 3. Exploratory Data Analysis (EDA)

Analyzed DTC frequency and distribution across:

- Vehicle systems
- Vehicle models
- Model years
- Geographic regions
- Monthly occurrence trends

Also compared event counts against the number of affected vehicles to avoid interpreting repeated events as independent vehicle failures.

### Step 4. Vehicle Telemetry Analysis

Selected DTCs were correlated with available telemetry parameters to explore potential operating-condition patterns.

The analysis focused on descriptive comparisons and statistical distributions rather than assuming that an observed association represents a confirmed failure mechanism.

### Step 5. Repair and Warranty Analysis

Connected DTC events with repair records to evaluate:

- Repair categories and service actions
- Repair status
- Root cause documentation
- Labor hours
- Warranty costs
- Time between the associated DTC event and repair record

### Step 6. Root Cause Confirmation Assessment

Evaluated cases documented without a confirmed root cause.

The objective was to identify DTCs that may require additional diagnostic investigation and engineering follow-up.

## 6. Key Findings

### DTC Frequency and System Distribution

Powertrain represented the largest share of diagnostic events, with 10,710 events (57.89%), followed by:

| System | Events | Share |
|---|---:|---:|
| Powertrain | 10,710 | 57.89% |
| Network | 3,967 | 21.44% |
| Chassis | 2,389 | 12.91% |
| Body | 1,434 | 7.75% |

P0301 was the most frequent DTC, with 2,322 recorded events.

### Monthly DTC Trends

December recorded 1,617 events, compared with 1,498 in November, representing a 7.94% month-over-month increase.

P0301 increased from 167 to 220 events (+31.74%), while the number of affected vehicles increased from 156 to 203 (+30.13%).

This suggests that the increase was primarily associated with a larger number of affected vehicles rather than a substantial increase in repeated events per vehicle.

### Vehicle Telemetry

P0301 showed higher median engine RPM and coolant temperature than P0101 in the analyzed records:

| Metric | P0301 | P0101 |
|---|---:|---:|
| Median engine RPM | 2,323.5 | 1,795 |
| Median coolant temperature | 96.0 °C | 90.4 °C |

These observations identify potential operating-condition differences that could guide further investigation. They do not establish causation or confirm a root cause.

### Warranty Analysis

- **P0301** generated the highest total warranty cost among the analyzed DTCs, approximately **$251,921.63** across 808 repair records.
- **P0101** had the highest average warranty cost per repair, approximately **$337.48**.

These results can help prioritize engineering investigations by considering both total financial impact and average repair cost.

### Root Cause Confirmation

- **C0040** had the highest percentage of records without a confirmed root cause (39.31%).
- **P0301** had the highest absolute number of unconfirmed cases, with 273 records (33.79%).

This distinction is important: prioritization should consider both the percentage of unconfirmed cases and the total number of affected repair records.

## 7. Engineering Recommendations

Based on the analysis, the following actions are proposed:

**1. Prioritize DTCs using multiple indicators**

Consider event frequency, affected vehicle population, monthly variation, warranty cost, and root cause confirmation status instead of relying exclusively on DTC frequency.

**2. Investigate P0301 operating conditions**

Review engine operating conditions, vehicle usage, and available freeze-frame information. Compare affected vehicles against appropriate reference populations to identify potential patterns.

**3. Investigate DTCs with high root cause uncertainty**

Prioritize C0040, P0133, U0100, and P0301 for further diagnostic review, considering both unconfirmed percentages and absolute case volumes.

**4. Validate diagnostic strategies with engineering teams**

Coordinate with Design, Software Controls, and Diagnostics Engineering to confirm the actual DTC enabling conditions, trigger thresholds, debounce logic, confirmation criteria, and available freeze-frame parameters.

**5. Improve data correlation**

Integrate additional information such as ECU communication status, CAN network events, battery voltage, ignition cycles, software versions, calibration levels, and vehicle production information.

**6. Establish continuous monitoring**

Develop recurring DTC and warranty dashboards to identify emerging patterns and monitor whether engineering countermeasures produce measurable improvements.

## 8. Project Limitations

The following limitations must be considered when interpreting the results:

- The dataset is synthetic and does not represent actual vehicle fleet performance.
- The analysis is descriptive and exploratory; observed associations do not establish causation.
- DTC event frequency is not equivalent to the number of defective vehicles.
- Repair records and root cause documentation may not represent a fully verified failure mechanism.
- The interval between a DTC event and an associated repair record is not necessarily the actual repair completion time.
- Vehicle exposure, mileage, driving conditions, and production population differences may affect comparisons.
- Additional engineering validation and real-world data would be required before implementing countermeasures.

## 9. Repository Structure

```text
connected-vehicle-analytics/
│
├── README.md
│
├── connected_vehicle_analysis.ipynb
│
├── sql/
│   ├── database_setup.sql
│   └── analysis_queries.sql
│
├── Tables
│   ├── vehicles.csv
│   ├── dtc_catalog.csv
│   ├── dtc_events.csv
│   ├── telemetry.csv
│   └── repair_records.csv
```

The `sql/` directory contains the database preparation scripts and analytical queries. The Jupyter Notebook documents the Python-based analysis and its results.

## 10. How to Reproduce the Analysis

### Prerequisites

- PostgreSQL
- Python 3.12 or compatible version
- Visual Studio Code or Jupyter Notebook

### Step 1. Clone the repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### Step 2. Prepare the PostgreSQL database

Create a local PostgreSQL database named:

```text
connected_vehicle_analytics
```

Execute the database setup SQL script to create the tables and load the synthetic dataset.

### Step 3. Install Python dependencies

```bash
python -m pip install -r requirements.txt
```

### Step 4. Configure the database connection

Open the Jupyter Notebook and update the database connection parameters in the first code cell using your own PostgreSQL username and password.

The notebook uses SQLAlchemy to connect to PostgreSQL and Pandas to retrieve the data into DataFrames.

> **Security note:** Never upload personal database credentials or passwords to GitHub.

### Step 5. Run the notebook

Open `connected_vehicle_analysis.ipynb`, select your Python environment as the Jupyter kernel, and execute the notebook cells.

## 11. Final Objective

This project demonstrates an approach to combining automotive engineering knowledge with data analytics to support connected vehicle quality monitoring.

The main objective is not only to identify statistical patterns, but also to translate those findings into engineering questions, diagnostic investigations, and potential actions that can support vehicle quality improvement.

---

**Author:** Mechatronics Engineer | NVH Testing | HVAC Design Release | Data Analytics

**Project Type:** Automotive Data Analytics Portfolio Project

**Data:** Synthetic / Educational
