
## 1. Overview

The HORIZON analysis identified relevant differences in reservation volume, cancellation behavior, commercial performance and booking patterns between City Hotel and Resort Hotel.

The following findings summarize the main results obtained through SQL analysis and Power BI.

## 2. Hotel Performance

City Hotel concentrates the largest share of reservations and estimated room revenue.

|Metric|City Hotel|Resort Hotel|
|---|---|---|
|Total Reservations|79,330|40,060|
|Completed Stays|46,228|28,938|
|Cancellation Rate|40.57%|27.04%|
|No-Show Rate|1.15%|0.73%|
|Average ADR|105.75|90.79|
|Average Stay|2.92 nights|4.14 nights|
|Estimated Room Revenue|14.39M|11.60M|

### Key Finding

City Hotel generates higher reservation volume and estimated total room revenue.

However, Resort Hotel has a lower cancellation rate and a longer average stay.

This suggests that the two properties have different commercial performance patterns and should not necessarily follow identical strategies.

## 3. Distribution Channel Dependency

The TA/TO distribution channel accounts for approximately 82% of all reservations.

This indicates a strong reliance on third-party distribution channels.

### Key Finding

The concentration of reservations through TA/TO represents an opportunity to investigate ways of strengthening direct booking channels and diversifying distribution.

## 4. Market Segment Performance

Online TA is the largest market segment by estimated room revenue, generating approximately 13.7M.

Direct and Online TA show almost identical average ADR values:

- Direct: 113.88
    
- Online TA: 113.86
    

### Key Finding

Online TA combines high booking volume with a strong ADR.

Direct bookings achieve a similar average ADR but represent a considerably smaller reservation volume.

Cancellation rates also vary across market segments:

- Groups: 60.69%
    
- Online TA: approximately 35.67%
    
- Offline TA/TO: approximately 33.36%
    
- Direct: approximately 13.66%
    

Groups has the highest cancellation rate among the main identified segments, making it an area worth further investigation.

## 5. Cancellation Patterns

Cancellation behavior varies according to booking characteristics.

The cancellation rate increases substantially across longer lead-time groups.

|Lead Time Group|Cancellation Rate|
|---|---|
|0–7 days|7.88%|
|365+ days|67.63%|

### Deposit Type

Cancellation rates also differ considerably by deposit type:

|Deposit Type|Cancellation Rate|
|---|---|
|No Deposit|27.26%|
|Non Refund|99.13%|
|Refundable|21.60%|

Non Refund reservations show an exceptionally high cancellation rate in this dataset.

### Key Finding

Reservations made far in advance are associated with substantially higher cancellation rates.

Deposit type and market segment also show considerable differences in cancellation behavior.

These patterns identify areas worth investigating, but they do not establish causal relationships.

## 6. Seasonal Patterns

The analysis identified seasonal variation in hotel performance.

August stands out as a particularly strong month for Resort Hotel in the available historical data.

In August 2017:

- Resort Hotel ADR: 201.68
    
- Resort Hotel average stay: 5.03 nights
    
- Resort Hotel estimated revenue per completed stay: 979.90
    

These observations suggest that seasonal demand and pricing patterns differ between the two properties.

The dataset covers partial calendar years at the beginning and end of the observation period, so annual and seasonal comparisons should be interpreted with this limitation in mind.

## 7. Overall Business Interpretation

The analysis highlights four central themes:

1. **Different hotel performance profiles:** City Hotel leads in reservation volume and estimated total room revenue, while Resort Hotel has lower cancellation rates and longer stays.
    
2. **Distribution concentration:** A large proportion of reservations comes through TA/TO.
    
3. **Cancellation exposure:** Longer booking lead times, certain deposit types and specific market segments are associated with higher cancellation rates.
    
4. **Seasonal differences:** The two properties show different patterns in pricing and stay duration across the available historical period.
    

## 8. Conclusion

HORIZON's booking data reveals opportunities to improve commercial strategy through distribution diversification, cancellation-risk management and hotel-specific planning.

The findings provide a foundation for the strategic recommendations presented in the project.

All revenue figures are estimates based on ADR and completed-stay nights, not verified accounting revenue. The observed relationships describe patterns in the dataset and should not be interpreted as proof of causation.