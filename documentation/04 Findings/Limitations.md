
# Project Limitations

## 1. Dataset Coverage

The analysis is based on historical hotel booking records covering July 2015 through August 2017.

The dataset does not represent current hotel operations or present-day market conditions.

Additionally, 2015 and 2017 are partial years, which limits direct annual comparisons and requires caution when interpreting seasonal patterns.

## 2. Reservation Status Interpretation

The dataset contains three final reservation statuses:

- Check-Out
    
- Canceled
    
- No-Show
    

The `is_canceled` field groups canceled reservations and no-shows together.

For this reason, the analysis uses `reservation_status` to distinguish between actual cancellations and no-shows whenever necessary.

Cancellation rates are calculated using reservations with a final status of `Canceled`, divided by total reservations.

## 3. Revenue Estimation

The dataset contains ADR (Average Daily Rate), but it does not include a payment ledger or verified financial transactions.

Estimated room revenue is calculated as:

**ADR × Total Stay Nights**

The calculation considers completed stays (`Check-Out`) with non-negative ADR values.

Therefore, the resulting figures are analytical estimates rather than confirmed accounting revenue.

The dataset does not provide sufficient information to verify actual payments, discounts, refunds, taxes or other financial adjustments.

The currency represented by the ADR field is not explicitly verified in the available project documentation. The dashboard's `$` symbol is retained as a visual convention, not as confirmation of a specific currency.

## 4. Occupancy and Inventory

The dataset does not contain information about:

- Total available rooms.
    
- Daily room inventory.
    
- Room availability.
    
- Rooms removed from service.
    

Consequently, occupancy rates and room utilization cannot be reliably calculated.

Reservation volume and completed stays should not be interpreted as occupancy measurements.

## 5. Profitability and Costs

No operating costs, distribution commissions, marketing expenses or other financial cost data are available.

Therefore, the analysis cannot establish:

- Net profit.
    
- Profit margins.
    
- Customer acquisition costs.
    
- Channel profitability.
    
- Net revenue after commissions.
    

Although the analysis identifies distribution channel concentration, it cannot determine whether a particular channel is more profitable than another.

## 6. Data Quality

The source dataset contains missing values in several columns:

|Column|Missing Values|
|---|---|
|`children`|4|
|`country`|488|
|`agent`|16,340|
|`company`|112,593|

These values were retained rather than replaced with unsupported assumptions.

One negative ADR value was identified and excluded from estimated revenue and average ADR calculations.

Some categorical values, such as `Undefined`, were excluded from specific visualizations when their sample size was too small for meaningful interpretation. These exclusions were applied at the visualization level and did not involve deleting source records.

## 7. Correlation and Causality

The analysis identifies associations between booking characteristics and reservation outcomes.

However, these relationships do not establish causation.

For example, the higher cancellation rate observed among long-lead-time reservations does not prove that booking further in advance directly causes cancellations.

Similarly, the high cancellation rate associated with certain deposit types or market segments does not establish the underlying reasons for those cancellations.

Further investigation and additional data would be required to establish causal relationships.

## 8. Business Interpretation

The findings and recommendations should be interpreted within the limitations of the available dataset.

They provide a basis for identifying commercial patterns and potential areas for improvement, but should not be treated as definitive financial or operational conclusions.

The historical results may help formulate business questions, but any proposed changes should be validated using current operational and financial information.

## 9. Final Statement

HORIZON is an analytical Business Intelligence case study built on historical reservation data.

Its purpose is to demonstrate data exploration, validation, SQL analysis, DAX modeling, visualization and business interpretation while maintaining transparency about data limitations.