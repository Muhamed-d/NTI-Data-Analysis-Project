use hotel

-- Insight:
-- Shows the number of successful bookings for each month, allowing the hotel
-- to identify peak and off-peak seasons.
-- Recommendation:
-- Increase seasonal staff, inventory, and room availability during peak months.
-- Schedule employee vacations and maintenance activities during off-peak periods
-- to optimize operational efficiency.

SELECT arrival_date_month
, COUNT(*) AS total_successful_bookings
FROM hotel_booking
WHERE is_canceled = 0
GROUP BY arrival_date_month
ORDER BY total_successful_bookings DESC

-- Insight:
-- Compares family and non-family bookings based on booking volume,
-- average daily rate (ADR), and average lead time to understand
-- differences in customer behavior and revenue generation.
-- Recommendation:
-- If families contribute higher revenue or book further in advance,
-- expand family-oriented services, create family vacation packages,
-- and increase marketing efforts targeting families during school holidays
-- and vacation seasons.

SELECT 
    CASE 
        WHEN children > 0 OR babies > 0 THEN 'Family'
        ELSE 'Non-Family'
    END AS guest_type,
    COUNT(*) AS total_bookings,
    ROUND(AVG(adr), 2) AS average_daily_rate,
    ROUND(AVG(lead_time), 0) AS avg_lead_time_days
FROM hotel_booking
WHERE is_canceled = 0
GROUP BY 
    CASE 
        WHEN children > 0 OR babies > 0 THEN 'Family'
        ELSE 'Non-Family'
    END

-- Insight:
-- Identifies the travel agents that generate the highest number of bookings,
-- the highest average daily rate (ADR), and the greatest estimated revenue
-- for the hotel.
-- Recommendation:
-- Strengthen partnerships with high-performing travel agents through
-- exclusive promotions or incentive programs, while evaluating the
-- performance of lower-performing agents to improve overall booking revenue.

SELECT 
    agent,
    COUNT(*) AS total_bookings,
    ROUND(AVG(adr), 2) AS average_daily_rate,
    ROUND(SUM(adr * (stays_in_week_nights + stays_in_weekend_nights)), 2) AS estimated_total_revenue
FROM hotel_booking
WHERE is_canceled = 0 AND agent IS NOT NULL
GROUP BY agent
ORDER BY estimated_total_revenue DESC