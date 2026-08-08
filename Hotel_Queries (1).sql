--1) Cancellation Rate by Hotel
--Insight: Shows which hotel has the highest cancellation rate.
--Recommendation: Investigate why cancellations are higher at that hotel and consider flexible pricing,
--deposit policies, or promotional offers.


SELECT
    hotel,
    COUNT(*) AS TotalBookings,
    SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END) AS TotalCanceled,
    ROUND(
        SUM(CASE WHEN is_canceled = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS CancellationRate
FROM Hotel_Booking
GROUP BY hotel
ORDER BY CancellationRate DESC;


--2) Top 10 Countries with the Most Guests
--Insight: Identifies the countries that contribute the largest number of bookings.
--Recommendation: Focus marketing campaigns on these countries while expanding advertising to underrepresented markets.


SELECT TOP 10
    country,
    COUNT(*) AS TotalBookings
FROM Hotel_Booking
WHERE country IS NOT NULL
GROUP BY country
ORDER BY TotalBookings DESC;


--3) Average Daily Rate by Customer Type
--Insight: Shows which customer type pays the highest room rates.
--Recommendation: Provide loyalty rewards for high-value customer groups while creating attractive packages for lower-paying segments.


SELECT
    customer_type,
    AVG(adr) AS AverageDailyRate
FROM Hotel_Booking
GROUP BY customer_type
ORDER BY AverageDailyRate DESC;


-- 4) Market Segments with More Than 5,000 Bookings
--Insight: Shows the most important market segments.
--Recommendation: Allocate more marketing resources to these high-performing customer segments.


SELECT
    market_segment,
    COUNT(*) AS TotalBookings
FROM Hotel_Booking
GROUP BY market_segment
--HAVING COUNT(*) > 5000
ORDER BY TotalBookings DESC;


-- 5) Revenue by Arrival Year
--Insight: Shows estimated revenue generated each year from completed bookings.
--Recommendation: Compare yearly performance to identify growth trends and adjust future pricing strategies.


SELECT
    arrival_date_year,
    SUM(adr) AS EstimatedRevenue
FROM Hotel_Booking
WHERE is_canceled = 0
GROUP BY arrival_date_year
ORDER BY arrival_date_year;


-- 6) Average Lead Time by Hotel
--Insight: Shows how far in advance customers book each hotel.
--Recommendation: Hotels with longer booking windows can introduce early-bird promotions,
--while hotels with shorter windows can target last-minute travelers.


SELECT
    hotel,
    AVG(lead_time) AS AverageLeadTime
FROM Hotel_Booking
GROUP BY hotel
ORDER BY AverageLeadTime DESC;


--7) Customers Who Requested Parking
--Insight: Shows how many customers request parking.
--Recommendation: Increase parking capacity if demand is high or offer paid parking packages.


SELECT
    required_car_parking_spaces,
    COUNT(*) AS TotalBookings
FROM Hotel_Booking
GROUP BY required_car_parking_spaces
ORDER BY required_car_parking_spaces;


-- 8) Distribution Channels Ranked by Bookings
--Insight: Identifies the most successful booking channels.
--Recommendation: Strengthen partnerships with the best-performing booking platforms
--while improving the performance of weaker channels.


SELECT
    distribution_channel,
    COUNT(*) AS TotalBookings
FROM Hotel_Booking
GROUP BY distribution_channel
ORDER BY TotalBookings DESC;


-- 9) Booking Status by Customer Type
--Insight: Shows how reservation outcomes differ across customer types.
--Recommendation: Identify customer groups with higher cancellation rates and offer incentives to reduce cancellations.

SELECT
    customer_type,
    reservation_status,
    COUNT(*) AS TotalReservations
FROM Hotel_Booking
GROUP BY customer_type, reservation_status
ORDER BY customer_type;


--10) Room Upgrade Analysis
--Insight: Shows how often guests receive a room different from the one they reserved.
--Recommendation: Frequent room changes may indicate inventory management issues.
--Improve room allocation to increase customer satisfaction.
--The hotel should investigate these cases to determine whether they represent
--upgrades, downgrades, or operational adjustments and work to improve room assignment accuracy.


SELECT
    reserved_room_type,
    assigned_room_type,
    COUNT(*) AS TotalBookings
FROM Hotel_Booking
WHERE reserved_room_type <> assigned_room_type
GROUP BY reserved_room_type, assigned_room_type
ORDER BY TotalBookings DESC;