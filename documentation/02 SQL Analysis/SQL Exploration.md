
## 1. Environment

The project uses Microsoft SQL Server for data exploration, validation and business analysis.

**Tools:**
- SQL Server 2025 Developer Edition.
- SQL Server Management Studio (SSMS) 22.

## 2. Database Structure

**Database:** `HORIZON`

**Source table:** `dbo.hotel_bookings_raw`

The original Hotel Booking Demand dataset was imported into SQL Server as a single raw table.

| Property | Value |
|---|---|
| Database | HORIZON |
| Schema | dbo |
| Table | hotel_bookings_raw |
| Records | 119,390 |
| Columns | 32 |

## 3. Exploration Objectives

The initial SQL exploration focused on understanding the dataset and establishing a reliable foundation for the analysis.

The main objectives were:

- Verify the number of records and columns.
- Inspect column names and data types.
- Identify missing values.
- Examine reservation status distribution.
- Compare City Hotel and Resort Hotel.
- Explore booking behavior and commercial variables.
- Validate key metrics before using them in Power BI.

## 4. Analytical Approach

SQL queries were organized around specific business questions rather than isolated technical exercises.

The exploration covered:

- Reservation volume and outcomes.
- Cancellation and no-show patterns.
- Hotel-level performance.
- Market segments and distribution channels.
- Average Daily Rate (ADR).
- Length of stay.
- Estimated room revenue.

## 5. Query Documentation Convention

Saved SQL queries follow a consistent comment structure:

```sql
-- OBJETIVO: Briefly describe the purpose of the query.
-- MÉTODO: Explain the main approach used.

```

This convention makes each query easier to understand, maintain and reuse.

## 6. Outcome

The exploratory stage established the dataset structure, validated the main analytical fields and provided the foundation for the subsequent business analysis.
