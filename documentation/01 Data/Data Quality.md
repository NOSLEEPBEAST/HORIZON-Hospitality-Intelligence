# Data Quality Assessment

## 1. Overview

The dataset was inspected and validated after being imported into SQL Server.

The original dataset contains 119,390 records and 32 columns.

The assessment focused on missing values, reservation status consistency and numerical values relevant to the business analysis.

## 2. Missing Values

Four columns contain NULL values.

|Column|Missing Records|
|---|---|
|children|4|
|country|488|
|agent|16,340|
|company|112,593|

The `company` column has the highest proportion of missing values.

Missing values were retained in the raw dataset rather than replaced with assumed information.

## 3. Reservation Status

The dataset distinguishes three reservation outcomes:

- `Check-Out`: The guest completed the stay.
    
- `Canceled`: The reservation was canceled.
    
- `No-Show`: The guest did not arrive.
    

An important distinction is that `is_canceled` groups canceled reservations and no-shows together.

For the business analysis, these outcomes were separated using `reservation_status` whenever the distinction was relevant.

## 4. ADR Validation

The `adr` column represents Average Daily Rate.

One negative ADR value was identified:

- Minimum negative value: -6.38
    

The negative ADR value was excluded from average ADR and estimated room revenue calculations to avoid distorting the results.

The original raw record was retained.

## 5. Date Considerations

The dataset covers July 2015 through August 2017.

The first and last years are partial periods, which limits direct annual comparisons.

Additionally, `reservation_status_date` represents the date when a reservation status was recorded, not the guest's arrival date.

## 6. Analytical Decisions

The following decisions were applied during the analysis:

- Raw data was preserved.
    
- Missing values were not arbitrarily imputed.
    
- No-shows were distinguished from canceled reservations.
    
- Negative ADR values were excluded from average ADR and estimated revenue calculations.
    
- Partial years were considered when interpreting temporal patterns.
    
- Associations between variables were not interpreted as proof of causation.
    

## 7. Limitations

The dataset does not include:

- Hotel room inventory or availability.
    
- Operating costs.
    
- A payment ledger.
    
- Verified accounting revenue.
    

Consequently, occupancy and profitability cannot be calculated reliably from this dataset.

Revenue figures presented in the project are estimates based on ADR and completed-stay duration, not actual financial records.