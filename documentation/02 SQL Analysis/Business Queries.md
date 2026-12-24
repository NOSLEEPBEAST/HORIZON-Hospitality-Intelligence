
## 1. Purpose

SQL queries were developed to investigate the main business questions behind the HORIZON project.

The analysis focused on reservation outcomes, commercial performance, distribution channels and differences between hotel properties.

## 2. Reservation Performance

**Business question:** Where are reservations being lost?

Analysis performed:
- Reservation cancellations by hotel.
- Cancellation rates by market segment.
- Cancellation rates by distribution channel.
- Cancellation patterns by lead time.
- Cancellation volume by deposit type.
- No-show distribution.

## 3. Commercial Performance

**Business question:** Which market segments and distribution channels contribute most to commercial performance?

Analysis performed:
- Reservation volume by market segment.
- Reservation volume by distribution channel.
- Estimated room revenue by market segment.
- Average ADR by market segment.
- Average length of stay by market segment.
- Comparative performance between City Hotel and Resort Hotel.

## 4. Hotel Comparison

**Business question:** How do City Hotel and Resort Hotel differ?

The comparison considered:

- Total reservation volume.
- Completed stays.
- Cancellation rates.
- No-show rates.
- Average ADR.
- Average length of stay.
- Total completed-stay nights.
- Estimated room revenue.

## 5. Booking Behavior and Seasonality

**Business question:** How do booking patterns change over time?

Analysis performed:
- Monthly reservation trends.
- Monthly estimated room revenue.
- Seasonal differences between hotel properties.
- Booking lead time distribution.
- Length-of-stay patterns.

Temporal analysis considered the limitations of partial years and the distinction between arrival dates and reservation status dates.

## 6. Main Analytical Findings

The SQL analysis identified several relevant patterns:

- City Hotel has a higher reservation volume and estimated total room revenue.
- City Hotel also has a higher cancellation rate than Resort Hotel.
- Resort Hotel has a longer average stay and a lower cancellation rate.
- TA/TO represents approximately 82% of reservations by distribution channel.
- Online TA is the largest market segment by estimated room revenue.
- Longer booking lead times are associated with higher cancellation rates.
- Non Refund deposit reservations show a strong association with cancellation.

These findings describe observed relationships and should not be interpreted as proof of causation.

## 7. Outcome

The SQL analysis provided the quantitative foundation for the Power BI dashboard and the business recommendations presented in the final project.
