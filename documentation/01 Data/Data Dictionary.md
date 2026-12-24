## 1. Overview

The original dataset contains 32 columns describing hotel reservations, guest characteristics, booking behavior and reservation outcomes.

Each row represents one reservation.

## 2. Reservation Information

|Column|Description|
|---|---|
|hotel|Hotel property: City Hotel or Resort Hotel.|
|is_canceled|Indicates whether a reservation was canceled or resulted in a no-show (1), or was not canceled (0).|
|reservation_status|Final reservation status: Canceled, Check-Out or No-Show.|
|reservation_status_date|Date when the reservation status was last recorded.|
|lead_time|Number of days between booking and arrival.|
|booking_changes|Number of changes made to the reservation.|
|days_in_waiting_list|Number of days the reservation was on the waiting list.|

## 3. Arrival and Stay Information

|Column|Description|
|---|---|
|arrival_date_year|Arrival year.|
|arrival_date_month|Arrival month.|
|arrival_date_week_number|Arrival week number.|
|arrival_date_day_of_month|Arrival day of the month.|
|stays_in_weekend_nights|Number of weekend nights.|
|stays_in_week_nights|Number of weekday nights.|

## 4. Guest Information

|Column|Description|
|---|---|
|adults|Number of adult guests.|
|children|Number of children.|
|babies|Number of babies.|
|country|Guest country of origin.|
|is_repeated_guest|Indicates whether the guest is a returning guest.|
|previous_cancellations|Number of previous canceled reservations.|
|previous_bookings_not_canceled|Number of previous reservations that were not canceled.|

## 5. Commercial Information

|Column|Description|
|---|---|
|market_segment|Market segment associated with the reservation.|
|distribution_channel|Channel through which the reservation was distributed.|
|deposit_type|Deposit policy associated with the reservation.|
|customer_type|Type of customer or booking relationship.|
|adr|Average Daily Rate associated with the reservation.|
|meal|Meal plan selected by the guest.|

## 6. Room Information

|Column|Description|
|---|---|
|reserved_room_type|Room type originally reserved.|
|assigned_room_type|Room type ultimately assigned.|
|required_car_parking_spaces|Number of requested parking spaces.|
|total_of_special_requests|Number of special requests made by the guest.|

## 7. Agent and Company Information

|Column|Description|
|---|---|
|agent|ID of the travel agency associated with the booking.|
|company|ID of the company associated with the booking.|

## 8. Important Analytical Considerations

- `is_canceled = 1` includes both canceled reservations and no-shows. Use `reservation_status` to distinguish between `Canceled`, `No-Show` and `Check-Out` outcomes.
    
- `reservation_status_date` records when a status was registered; it is not the guest's arrival date.
    
- `adr` represents Average Daily Rate, not total reservation revenue.
    
- `lead_time` measures the number of days between booking and arrival.
    
- Missing values in some columns must be considered during data quality assessment.