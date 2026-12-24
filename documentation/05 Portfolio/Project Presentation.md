# HORIZON — Hospitality Intelligence

## Project Overview

HORIZON is a Business Intelligence portfolio project focused on analyzing hotel booking behavior, commercial performance and cancellation patterns.

The project uses historical reservation data from two properties — City Hotel and Resort Hotel — to identify business patterns and explore opportunities for improving commercial decision-making.

## Business Context

The analysis addresses the following business question:

> What factors are associated with booking completion, and how can each hotel improve its commercial performance?

The project simulates a Junior Data Analyst working on a hospitality business intelligence assignment.

## Dataset

|Attribute|Description|
|---|---|
|Dataset|Hotel Booking Demand|
|Records|119,390|
|Columns|32|
|Properties|City Hotel and Resort Hotel|
|Period|July 2015 – August 2017|

The dataset contains historical booking records, including reservation status, customer characteristics, distribution channels, pricing information and stay duration.

## Tools and Technologies

|Tool|Purpose|
|---|---|
|SQL Server|Data exploration, validation and business queries|
|Power BI|Data modeling, DAX calculations and dashboard development|
|Obsidian|Project documentation|

## Analytical Scope

The project focuses on five main areas:

1. **Hotel Performance:** Comparison of reservation volume, completed stays, cancellation rates and estimated room revenue.
    
2. **Commercial Performance:** Analysis of distribution channels and market segments.
    
3. **Cancellation Analysis:** Investigation of cancellation patterns by lead time, deposit type, market segment and hotel.
    
4. **Seasonality:** Exploration of historical booking and pricing patterns.
    
5. **Business Recommendations:** Identification of potential opportunities based on observed data patterns.
    

## Key Results

- City Hotel accounts for 79,330 reservations, compared with 40,060 at Resort Hotel.
    
- City Hotel has a higher cancellation rate (40.57% versus 27.04%).
    
- Resort Hotel has a longer average stay (4.14 versus 2.92 nights).
    
- Approximately 82% of reservations are associated with the TA/TO distribution channel.
    
- Longer booking lead times are associated with substantially higher cancellation rates.
    

Estimated room revenue is calculated from ADR and completed-stay nights. It should not be interpreted as verified accounting revenue.

## Dashboard

The Power BI dashboard contains four pages:

- Executive Overview
    
- Commercial Performance
    
- Booking & Cancellation Analysis
    
- Executive Insights
    

The dashboard provides an interactive overview of hotel performance, commercial patterns and potential business opportunities.

## Project Scope

HORIZON is designed as a local Business Intelligence project.

The workflow uses SQL Server for data analysis and Power BI for visualization. Cloud deployment, automated pipelines and paid infrastructure are outside the project's scope.

## Outcome

This project demonstrates practical skills in:

- SQL querying and data validation.
    
- Data modeling and DAX calculations.
    
- Power BI dashboard development.
    
- Business analysis and interpretation.
    
- Analytical documentation and communication.
    

## Important Limitations

The analysis is based on historical data from 2015–2017. It does not include verified payments, operating costs, distribution commissions or hotel inventory.

Findings describe historical associations and should not be interpreted as proof of causation.