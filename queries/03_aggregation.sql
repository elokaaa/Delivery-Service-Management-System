-- Aggregation and grouping
SELECT COUNT(*) AS total_orders FROM orders;
SELECT order_status, COUNT(*) AS order_count FROM orders GROUP BY order_status ORDER BY order_count DESC;
SELECT zone_id, COUNT(*) AS orders_in_zone FROM orders GROUP BY zone_id ORDER BY orders_in_zone DESC;
SELECT payment_method, SUM(amount) AS collected_amount
FROM payments WHERE payment_status = 'paid' GROUP BY payment_method;
SELECT ROUND(AVG(rating),2) AS average_rating, COUNT(*) AS feedback_count FROM customer_feedback;
SELECT courier_id, COUNT(*) AS assigned_deliveries FROM deliveries GROUP BY courier_id ORDER BY assigned_deliveries DESC;
