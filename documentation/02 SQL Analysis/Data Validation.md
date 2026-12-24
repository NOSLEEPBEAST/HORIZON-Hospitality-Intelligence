
## 1. Purpose

Data validation was performed in SQL Server to verify the consistency of the source dataset and establish reliable metrics for the business analysis.

## 2. Record Validation

The imported table was checked against the original dataset.

| Validation | Result |
|---|---:|
| Total records | 119,390 |
| Total columns | 32 |
| City Hotel records | 79,330 |
| Resort Hotel records | 40,060 |

The sum of both hotel categories matches the total number of records.

## 3. Reservation Status Validation

Reservation outcomes were checked using the `reservation_status` column.

| Reservation Status | City Hotel | Resort Hotel |
|---|---:|---:|
| Check-Out | 46,228 | 28,938 |
| Canceled | 32,186 | 10,831 |
| No-Show | 916 | 291 |
| **Total** | **79,330** | **40,060** |

The three reservation outcomes account for all records in each hotel category.

## 4. Cancellation Rate Validation

Cancellation rates were calculated using the following definition:

**Cancellation Rate = Canceled Reservations / Total Reservations**

| Hotel | Cancellation Rate |
|---|---:|
| City Hotel | 40.57% |
| Resort Hotel | 27.04% |

The denominator includes all reservations, including no-shows.

## 5. Commercial Metrics Validation

The following hotel-level metrics were established:

| Metric | City Hotel | Resort Hotel |
|---|---:|---:|
| Average ADR | 105.75 | 90.79 |
| Average stay | 2.92 nights | 4.14 nights |
| Total completed-stay nights | 135,153 | 119,877 |
| Estimated room revenue | 14,394,410.18 | 11,601,914.04 |

## 6. Estimated Revenue Calculation

Estimated room revenue was calculated using:

**Estimated Revenue = ADR × Total Nights**

The calculation includes only completed stays (`Check-Out`) with non-negative ADR values.

This metric is an analytical estimate, not verified accounting revenue.

## 7. Validation Outcome

The validation stage confirmed that:

- Hotel-level record counts reconcile with the dataset total.
- Reservation statuses account for all records.
- Cancellation rates use a consistent denominator.
- Key commercial metrics are calculated using defined business rules.
- Negative ADR values are excluded from estimated revenue calculations.
