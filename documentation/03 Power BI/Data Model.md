
# Power BI Data Model

## 1. Overview

Power BI was used to transform the validated SQL Server dataset into an interactive Business Intelligence dashboard.

The objective was to present the main business metrics and analytical findings through a clear, executive-oriented interface.

## 2. Data Source

The dashboard connects to the HORIZON database hosted in SQL Server.

| Property | Value |
|---|---|
| Server | localhost |
| Database | HORIZON |
| Schema | dbo |
| Source table | hotel_bookings_raw |
| Records | 119,390 |
| Columns | 32 |

## 3. Data Model Structure

The Power BI model uses a single imported table:

- `hotel_bookings_raw`

No relationships between tables were required because all analytical fields are contained in the same source table.

## 4. Data Types

Column data types were reviewed to ensure that Power BI could correctly interpret the source information.

Key configurations included:

- `adr`: Decimal number.
- Reservation counts and numerical booking fields: Whole number.
- Categorical fields: Text.
- `reservation_status_date`: Date.

## 5. Calculated Fields

A calculated column was created to group reservations according to booking lead time.

**Column:** `Lead Time Group`

Groups:

- 0–7 days
- 8–30 days
- 31–90 days
- 91–180 days
- 181–365 days
- 365+ days

This classification supports the analysis of cancellation patterns according to booking anticipation.

## 6. Modeling Approach

The model was kept intentionally simple, using the original validated table as the primary analytical source.

Business metrics were implemented through DAX measures, allowing calculations to respond dynamically to visual filters and report interactions.

## 7. Outcome

The resulting model provides the foundation for the HORIZON dashboard, supporting hotel comparisons, commercial performance analysis and cancellation risk assessment.
