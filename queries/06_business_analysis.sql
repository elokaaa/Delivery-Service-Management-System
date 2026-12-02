-- 1. Average delivery time in minutes (completed deliveries only).
SELECT ROUND(AVG(EXTRACT(EPOCH FROM (d.delivered_at-d.picked_up_at))/60.0)::numeric,1)
       AS avg_delivery_minutes
FROM deliveries d WHERE d.delivered_at IS NOT NULL AND d.picked_up_at IS NOT NULL;

-- 2. Most active couriers by completed deliveries.
SELECT c.full_name, COUNT(*) AS completed_deliveries
FROM couriers c JOIN deliveries d ON d.courier_id=c.courier_id
WHERE d.delivery_status IN ('delivered','delayed')
GROUP BY c.courier_id,c.full_name
ORDER BY completed_deliveries DESC, c.full_name;

-- 3. Delayed order percentage among orders with a completed delivery.
WITH completed AS (
 SELECT o.order_id, (d.delivered_at > o.promised_at) AS is_late
 FROM orders o JOIN deliveries d ON d.order_id=o.order_id
 WHERE d.delivered_at IS NOT NULL
)
SELECT COUNT(*) FILTER (WHERE is_late) AS delayed_orders,
       COUNT(*) AS completed_orders,
       ROUND(100.0*COUNT(*) FILTER (WHERE is_late)/NULLIF(COUNT(*),0),2) AS delayed_percent
FROM completed;

-- 4. Demand by delivery zone.
SELECT z.zone_name, COUNT(o.order_id) AS order_count
FROM delivery_zones z LEFT JOIN orders o ON o.zone_id=z.zone_id
GROUP BY z.zone_id,z.zone_name ORDER BY order_count DESC;

-- 5. Courier performance: volume and customer rating.
SELECT c.full_name, COUNT(DISTINCT d.delivery_id) AS completed_count,
       ROUND(AVG(f.rating),2) AS average_rating
FROM couriers c LEFT JOIN deliveries d ON d.courier_id=c.courier_id
 AND d.delivered_at IS NOT NULL
LEFT JOIN customer_feedback f ON f.delivery_id=d.delivery_id
GROUP BY c.courier_id,c.full_name
ORDER BY completed_count DESC, average_rating DESC NULLS LAST;

-- 6. Paid revenue by payment method.
SELECT payment_method, COUNT(*) AS transactions, SUM(amount) AS revenue
FROM payments WHERE payment_status='paid'
GROUP BY payment_method ORDER BY revenue DESC;

-- 7. Open delivery issues for support follow-up.
SELECT i.issue_id,o.order_id,c.full_name AS courier,i.issue_type,i.description,i.reported_at
FROM delivery_issues i JOIN deliveries d ON d.delivery_id=i.delivery_id
JOIN orders o ON o.order_id=d.order_id JOIN couriers c ON c.courier_id=d.courier_id
WHERE i.resolution_status <> 'resolved' ORDER BY i.reported_at;
