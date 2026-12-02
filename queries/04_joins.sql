-- INNER JOIN / LEFT JOIN examples
SELECT o.order_id, c.full_name AS customer, z.zone_name, o.service_type, o.order_status
FROM orders o JOIN customers c ON c.customer_id=o.customer_id
JOIN delivery_zones z ON z.zone_id=o.zone_id ORDER BY o.order_id;

SELECT d.delivery_id, o.order_id, co.full_name AS courier, v.vehicle_type, d.delivery_status
FROM deliveries d JOIN orders o ON o.order_id=d.order_id
JOIN couriers co ON co.courier_id=d.courier_id
LEFT JOIN vehicles v ON v.vehicle_id=d.vehicle_id ORDER BY d.delivery_id;

SELECT c.full_name, COUNT(f.feedback_id) AS feedback_count, ROUND(AVG(f.rating),2) AS avg_rating
FROM couriers c LEFT JOIN deliveries d ON d.courier_id=c.courier_id
LEFT JOIN customer_feedback f ON f.delivery_id=d.delivery_id
GROUP BY c.courier_id,c.full_name ORDER BY avg_rating DESC NULLS LAST;

SELECT o.order_id, p.amount, p.payment_method, p.payment_status
FROM orders o LEFT JOIN payments p ON p.order_id=o.order_id ORDER BY o.order_id;
