
## 1. Overview

DAX (Data Analysis Expressions) was used to create measures and calculated columns for the HORIZON Power BI dashboard.

These calculations support reservation performance, cancellation analysis, estimated room revenue, stay duration and commercial indicators.

All calculations are based on the `hotel_bookings_raw` table.

## 2. Reservation Metrics

### Total Reservations

Counts all reservation records.

```
Reservas Totales =
COUNTROWS('hotel_bookings_raw')
```

### Completed Stays

Counts reservations with a final status of `Check-Out`.

```
Estadías Completadas =
CALCULATE(
    COUNTROWS('hotel_bookings_raw'),
    'hotel_bookings_raw'[reservation_status] = "Check-Out"
)
```

### Canceled Reservations

Counts reservations with a final status of `Canceled`.

```
Reservas Canceladas =
CALCULATE(
    COUNTROWS('hotel_bookings_raw'),
    'hotel_bookings_raw'[reservation_status] = "Canceled"
)
```

### No-Shows

Counts reservations with a final status of `No-Show`.

```
No-Shows =
CALCULATE(
    COUNTROWS('hotel_bookings_raw'),
    'hotel_bookings_raw'[reservation_status] = "No-Show"
)
```

## 3. Cancellation Metrics

### Cancellation Rate

Calculates canceled reservations as a percentage of all reservations.

```
Tasa de Cancelación =
DIVIDE(
    [Reservas Canceladas],
    [Reservas Totales],
    0
)
```

### No-Show Rate

Calculates no-shows as a percentage of all reservations.

```
Tasa de No-Show =
DIVIDE(
    [No-Shows],
    [Reservas Totales],
    0
)
```

### Cancellation Rate by Market Segment

Calculates the cancellation rate within each market segment. The measure responds to the segment filter applied by the visual.

```
Tasa Cancelación por Segmento =
DIVIDE(
    [Reservas Canceladas],
    [Reservas Totales],
    0
)
```

### Cancellation Rate by Deposit Type

Calculates the cancellation rate within each deposit type. The measure responds to the deposit filter applied by the visual.

```
Tasa Cancelación por Depósito =
DIVIDE(
    [Reservas Canceladas],
    [Reservas Totales],
    0
)
```

Both measures use the same calculation logic. Their analytical context is determined by the fields used in each visual.

## 4. Revenue and Pricing Metrics

### Estimated Room Revenue

Estimates room revenue using ADR multiplied by the total number of nights for completed stays.

Negative ADR values are excluded.

```
Ingresos Estimados =
CALCULATE(
    SUMX(
        'hotel_bookings_raw',
        'hotel_bookings_raw'[adr] *
        (
            'hotel_bookings_raw'[stays_in_week_nights] +
            'hotel_bookings_raw'[stays_in_weekend_nights]
        )
    ),
    'hotel_bookings_raw'[reservation_status] = "Check-Out",
    'hotel_bookings_raw'[adr] >= 0
)
```

### Average Daily Rate (ADR)

Calculates the average ADR for completed stays with non-negative values.

```
ADR Promedio =
CALCULATE(
    AVERAGE('hotel_bookings_raw'[adr]),
    'hotel_bookings_raw'[reservation_status] = "Check-Out",
    'hotel_bookings_raw'[adr] >= 0
)
```

## 5. Stay Duration Metrics

### Average Stay Duration

Calculates the average number of nights for completed stays.

```
Duración Promedio =
CALCULATE(
    AVERAGEX(
        'hotel_bookings_raw',
        'hotel_bookings_raw'[stays_in_week_nights] +
        'hotel_bookings_raw'[stays_in_weekend_nights]
    ),
    'hotel_bookings_raw'[reservation_status] = "Check-Out"
)
```

## 6. Distribution Channel Metrics

### TA/TO Reservation Share

Calculates the proportion of reservations associated with the TA/TO distribution channel.

The denominator removes the distribution channel filter while preserving other report filters.

```
Reservas TA/TO % =
DIVIDE(
    CALCULATE(
        [Reservas Totales],
        'hotel_bookings_raw'[distribution_channel] = "TA/TO"
    ),
    CALCULATE(
        [Reservas Totales],
        REMOVEFILTERS('hotel_bookings_raw'[distribution_channel])
    ),
    0
)
```

## 7. Calculated Columns

### Lead Time Group

Classifies reservations into lead-time categories to support cancellation pattern analysis.

```
Lead Time Group =
SWITCH(
    TRUE(),
    'hotel_bookings_raw'[lead_time] <= 7, "0–7 days",
    'hotel_bookings_raw'[lead_time] <= 30, "8–30 days",
    'hotel_bookings_raw'[lead_time] <= 90, "31–90 days",
    'hotel_bookings_raw'[lead_time] <= 180, "91–180 days",
    'hotel_bookings_raw'[lead_time] <= 365, "181–365 days",
    "365+ days"
)
```

### Arrival Date

Builds a date value from the original arrival year, month and day fields. This column is used as the basis for the monthly reservation trend.

```
Arrival Date =
DATE(
    'hotel_bookings_raw'[arrival_date_year],
    SWITCH(
        'hotel_bookings_raw'[arrival_date_month],
        "January", 1,
        "February", 2,
        "March", 3,
        "April", 4,
        "May", 5,
        "June", 6,
        "July", 7,
        "August", 8,
        "September", 9,
        "October", 10,
        "November", 11,
        "December", 12
    ),
    'hotel_bookings_raw'[arrival_date_day_of_month]
)
```

### Arrival Month

Creates a month-level date from `Arrival Date`, allowing reservations to be grouped chronologically by arrival month.

```
Arrival Month =
DATE(
    YEAR('hotel_bookings_raw'[Arrival Date]),
    MONTH('hotel_bookings_raw'[Arrival Date]),
    1
)
```

The monthly reservation trend uses `Arrival Month` directly on the X-axis, rather than the automatic date hierarchy or `reservation_status_date`.

## 8. Formatting

Measures were formatted according to their analytical purpose:

- Reservation counts: Whole numbers.
    
- Cancellation and no-show rates: Percentages.
    
- ADR: Two decimal places.
    
- Average stay duration: Decimal numbers.
    
- Estimated revenue: Displayed in millions in executive-level visuals.
    

## 9. Important Considerations

- Cancellation and no-show rates use total reservations as their denominator.
    
- Canceled reservations are identified through `reservation_status = "Canceled"`. No-shows are counted separately.
    
- Cancellation rates by segment and deposit type are calculated within each visual's filter context.
    
- Estimated room revenue is not verified accounting revenue.
    
- DAX measures respond dynamically to report filters and visual context.
    
- `Lead Time Group`, `Arrival Date` and `Arrival Month` are calculated columns, not measures.
    
- Monthly reservation trends are based on arrival dates, not reservation status dates.
    

## Related Documentation

- Data Model
    
- Dashboard Design
    
- Executive Findings
    
- Business Queries