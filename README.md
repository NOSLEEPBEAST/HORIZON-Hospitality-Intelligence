# HORIZON Hospitality Intelligence

**A Business Intelligence project exploring hotel booking performance, commercial channels and cancellation patterns.**

![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)
![SQL Server](https://img.shields.io/badge/SQL%20Server-Data%20Analysis-CC2927?logo=microsoftsqlserver&logoColor=white)
![Project Status](https://img.shields.io/badge/Status-Completed-success)

HORIZON Hospitality Intelligence is a portfolio project focused on analyzing hotel booking data to identify commercial patterns, understand cancellation behavior and generate business insights.

The project simulates a Business Intelligence assignment for a hospitality group, using SQL Server for data exploration and analysis and Power BI for data modeling, DAX calculations and dashboard development.

---

## 1. Project Overview

The project analyzes historical booking records from two hotels: a City Hotel and a Resort Hotel.

The analysis focuses on booking performance, cancellation behavior, customer booking patterns and commercial channel performance.

The objective is to transform raw booking data into meaningful information that can support business understanding and decision-making.

## 2. Business Question

**What factors are associated with booking completion, and how can each hotel improve its commercial performance?**

To address this question, the analysis explores:

- Differences in booking performance between the two hotels.
- Cancellation patterns across market segments and deposit types.
- Distribution and dependency on commercial booking channels.
- Lead time patterns and their relationship with cancellations.
- Estimated room revenue across hotels and market segments.

## 3. Dataset

The project uses the Hotel Booking Demand dataset.

| Attribute | Description |
|---|---|
| Records | 119,390 bookings |
| Variables | 32 columns |
| Hotels | City Hotel and Resort Hotel |
| Period | July 2015 – August 2017 |
| Data type | Historical hotel booking records |

The dataset contains booking information such as arrival dates, length of stay, customer type, market segment, distribution channel, deposit type, cancellation status and average daily rate (ADR).

The original dataset is not included in this repository. Refer to the dataset documentation for its source, structure and relevant data considerations.

**Data Source:** [Hotel Booking Demand Dataset – GitHub mirror](https://github.com/aaqibqadeer/Hotel-booking-demand)

**Original research:** Nuno António, Ana Almeida and Luis Nunes (2019), *Hotel Booking Demand Datasets*, Data in Brief.

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| SQL Server | Data exploration, querying and validation |
| SQL Server Management Studio (SSMS) | SQL development and database management |
| Power BI Desktop | Data modeling and dashboard development |
| DAX | Measures and calculated columns |
| Obsidian / Markdown | Project documentation |

## 5. Dashboard Preview

The Power BI dashboard is organized into four pages.

### Executive Overview

![Executive Overview](documentation/screenshots/Executive_Overview.jpeg)

Provides a high-level view of booking volume, completed stays, cancellation rates and estimated room revenue.

### Commercial Performance

![Commercial Performance](documentation/screenshots/Commercial_Performance.jpeg)

Explores booking distribution, commercial channel dependency, market segments and estimated room revenue.

### Booking & Cancellation Analysis

![Booking & Cancellation Analysis](documentation/screenshots/Booking_Cancellation_Analysis.jpeg)

Examines cancellation rates across deposit types, market segments, distribution channels and lead-time groups.

### Executive Insights

![Executive Insights](documentation/screenshots/Executive_Insights.jpeg)

Consolidates the main analytical findings and business opportunities identified throughout the project.

## 6. Key Findings

### Hotel Performance

- City Hotel accounts for approximately 66.4% of all bookings.
- City Hotel has a higher cancellation rate (40.57%) than Resort Hotel (27.04%).
- Resort Hotel has a longer average stay (4.14 nights compared with 2.92 nights).
- City Hotel generates higher estimated total room revenue, while Resort Hotel has higher estimated revenue per completed stay.

### Commercial Channels

- Travel agencies and tour operators account for approximately 82% of all bookings.
- Online Travel Agencies represent the largest estimated room revenue contribution, at approximately $13.7 million.
- The high concentration of bookings through intermediary channels highlights an opportunity to investigate channel diversification.

### Cancellation Patterns

- Group bookings show a cancellation rate of approximately 60.69%.
- Non-refundable deposits are associated with a cancellation rate of 99.13%.
- Bookings with a lead time of 365 days or more have a substantially higher cancellation rate (67.63%) than bookings made within 0–7 days (7.88%).

These findings describe associations in the historical data and should not be interpreted as proof of causation.

## 7. Project Structure

```text
Horizon_Project/
│
├── README.md
├── HORIZON.pdf
├── .gitignore
│
├── SQL/
│   ├── Queries_Inicial.sql
│   ├── Kpis_Ejecutivos.sql
│   ├── Analisis_Comercial_Inicial.sql
│   └── Analisis_Comercial_Segundo.sql
│
├── HORIZON_VISUAL/
│   └── HORIZON.pbix
│
├── dashboards assets/
│   ├── booking_cancellation.png
│   ├── commercial_performance.png
│   ├── executive_insights.png
│   ├── executive_overview.png
│   └── strategic_opportunities.png
│
└── documentation/
    ├── 00 Project Overview/
    │   └── Project Brief.md
    │
    ├── 01 Data/
    │   ├── Data Dictionary.md
    │   ├── Data Quality.md
    │   └── Dataset Description.md
    │
    ├── 02 SQL Analysis/
    │   ├── Business Queries.md
    │   ├── Data Validation.md
    │   └── SQL Exploration.md
    │
    ├── 03 Power BI/
    │   ├── Dashboard Design.md
    │   ├── Data Model.md
    │   └── DAX Measures.md
    │
    ├── 04 Findings/
    │   ├── Business Recommendations.md
    │   ├── Executive Findings.md
    │   └── Limitations.md
    │
    ├── 05 Portfolio/
    │   ├── Dashboard Preview.md
    │   ├── GitHub Publication.md
    │   └── Project Presentation.md
    │
    ├── screenshots/
    │   ├── Booking_Cancellation_Analysis.jpeg
    │   ├── Commercial_Performance.jpeg
    │   ├── Executive_Insights.jpeg
    │   └── Executive_Overview.jpeg
    │
    └── HORIZON hub.md
```

The original dataset (`hotel_bookings.csv`) and Obsidian configuration (`.obsidian/`) are excluded from the public repository.

## 8. Limitations

The analysis has several limitations that should be considered when interpreting its findings:

- The dataset covers a historical period from 2015 to 2017, with partial years at the beginning and end.
- The `is_canceled` field includes both cancellations and no-shows. Cancellation rates in this project are calculated using `reservation_status = 'Canceled'`.
- Estimated room revenue is calculated using ADR multiplied by the number of nights for completed stays with non-negative ADR. It does not represent verified accounting revenue.
- The dataset does not contain hotel inventory or room availability information, so occupancy rates cannot be calculated.
- Cost and commission data are unavailable; therefore, profitability and channel margins cannot be established.
- The currency represented by the ADR field is not verified. The `$` symbol is used as a visual convention in the dashboard.
- Observed relationships do not establish causation.

For further methodological details, refer to the project documentation.

## 9. Project Scope

HORIZON is a local Business Intelligence project developed using SQL Server and Power BI Desktop.

The project focuses on data analysis, modeling, visualization and business interpretation. It does not include cloud deployment, automated data pipelines or hosted infrastructure.

## 10. Final Outcome

HORIZON demonstrates an end-to-end analytical workflow, from raw booking data exploration and SQL querying to data modeling, DAX calculations, dashboard development and business recommendations.

The final result is a documented and interactive Business Intelligence dashboard designed to communicate hotel performance indicators and support evidence-based commercial analysis.