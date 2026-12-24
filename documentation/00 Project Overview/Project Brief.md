# HORIZON Hospitality Intelligence

**Project Type:** Business Intelligence / Data Analytics

**Role:** Junior Data Analyst — Simulated Business Case

**Status:** Project Completed · GitHub Publication Pending

---

## 1. Project Overview

HORIZON is a fictional hospitality group created as the business context for a Business Intelligence portfolio project.

The project analyzes historical hotel booking data to explore commercial performance, reservation cancellations, distribution channels, market segments and differences between hotel types.

The objective is to transform raw booking data into meaningful business insights through SQL analysis, data modeling and Power BI visualization.

The project was developed locally using SQL Server and Power BI Desktop.

## 2. Business Question

> What factors are associated with booking completion, and how can each hotel improve its commercial performance?

## 3. Business Context

The analysis focuses on two hotel properties located in Portugal:

- **City Hotel:** An urban hotel with a higher volume of reservations.
    
- **Resort Hotel:** A leisure-oriented property with different booking patterns and longer average stays.
    

The fictional HORIZON business context provides a framework for comparing both establishments and interpreting their commercial performance.

## 4. Dataset

**Source:** Hotel Booking Demand Dataset.

**Reference:** Antonio, Almeida and Nunes (2019), _Hotel booking demand datasets_.

Dataset characteristics:

- 119,390 reservation records.
    
- 32 original columns.
    
- Two hotel types: City Hotel and Resort Hotel.
    
- Historical data covering July 2015 to August 2017.
    
- Original format: CSV.
    
- Working database: SQL Server.
    
- Main table: `dbo.hotel_bookings_raw`.
    

The dataset is publicly available and does not represent internal records from HORIZON or an actual company.

## 5. Technology Stack

- **SQL Server:** Data exploration, validation and analytical queries.
    
- **SQL Server Management Studio (SSMS):** SQL development and database management.
    
- **Power BI Desktop:** Data modeling, dashboard development and visualization.
    
- **DAX:** Measures and calculated columns.
    
- **Obsidian / Markdown:** Technical and project documentation.
    

## 6. Project Objectives

1. Explore and validate the source dataset.
    
2. Analyze reservation outcomes, cancellations and no-shows.
    
3. Evaluate distribution channels and market segments.
    
4. Compare the commercial performance of both hotels.
    
5. Analyze booking lead time, deposit types and length of stay.
    
6. Estimate room revenue from completed stays.
    
7. Develop an executive-oriented Power BI dashboard.
    
8. Document analytical findings, recommendations and limitations.
    

## 7. Project Deliverables

The completed project includes:

- SQL scripts for data exploration, validation and business analysis.
    
- Documented dataset structure and data quality assessment.
    
- Data model and DAX calculations.
    
- A four-page interactive Power BI dashboard:
    
    - Executive Overview.
        
    - Commercial Performance.
        
    - Booking & Cancellation Analysis.
        
    - Executive Insights.
        
- Executive findings and business recommendations.
    
- Project documentation and dashboard screenshots.
    
- A README prepared for public portfolio presentation.
    

## 8. Key Analytical Results

- City Hotel accounts for 79,330 reservations, compared with 40,060 for Resort Hotel.
    
- City Hotel has a higher cancellation rate (40.57%) than Resort Hotel (27.04%).
    
- Resort Hotel has a longer average stay (4.14 nights compared with 2.92 nights).
    
- City Hotel generates approximately 14.39 million in estimated room revenue, compared with 11.60 million for Resort Hotel.
    
- The Groups market segment presents a cancellation rate of approximately 60.69%.
    
- Non-refundable deposits are associated with a cancellation rate of approximately 99.13%.
    
- Travel agencies and tour operators account for approximately 82% of reservations.
    

These results describe patterns in the historical dataset and should not be interpreted as evidence of causation.

## 9. Scope and Limitations

The project is based on historical booking records and has the following limitations:

- The dataset covers July 2015 to August 2017 and does not represent current market conditions.
    
- The years 2015 and 2017 are incomplete.
    
- Cancellation rates are calculated using `reservation_status = 'Canceled'`, distinguishing actual cancellations from no-shows.
    
- Estimated room revenue is calculated using ADR multiplied by the total number of nights for completed stays with non-negative ADR.
    
- Estimated revenue is not verified accounting revenue.
    
- The dataset does not include hotel inventory or room availability, so actual occupancy rates cannot be calculated.
    
- Operating costs and commission data are unavailable, preventing profitability and margin calculations.
    
- The currency associated with ADR is not verified. The `$` symbol is used as a visual convention in the dashboard.
    
- Analytical associations do not establish causal relationships.
    

## 10. Final Project Status

The data exploration, SQL analysis, Power BI development and project documentation have been completed.

The final dashboard contains four pages and consolidates the main findings into an interactive Business Intelligence deliverable.

The remaining activity is the final repository review and public GitHub publication.

Cloud deployment, automated data pipelines and hosted infrastructure are not part of the project scope.

---

**Project:** HORIZON Hospitality Intelligence

**Nature:** Simulated Business Intelligence case study using a public historical dataset.