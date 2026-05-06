CREATE DATABASE ss06_ex04;
USE ss06_ex04;

SELECT hotel_id, COUNT(*) AS completed_orders, AVG(total_price) AS avg_revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50 AND AVG(total_price) > 3000000;