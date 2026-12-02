-- CASE expressions and safe DML examples.
SELECT order_id, order_status,
 CASE WHEN order_status='delivered' THEN 'Completed'
      WHEN order_status IN ('delayed','in_transit') THEN 'Needs monitoring'
      WHEN order_status='cancelled' THEN 'Cancelled'
      ELSE 'New request' END AS management_label
FROM orders ORDER BY order_id;

SELECT d.delivery_id, o.promised_at, d.delivered_at,
 CASE WHEN d.delivered_at IS NULL THEN 'In progress'
      WHEN d.delivered_at > o.promised_at THEN 'Late'
      ELSE 'On time' END AS punctuality
FROM deliveries d JOIN orders o ON o.order_id=d.order_id;

-- Example UPDATE inside a transaction; rollback keeps demo data unchanged.
BEGIN;
UPDATE delivery_issues SET resolution_status='in_progress'
WHERE issue_id=3 AND resolution_status='open';
ROLLBACK;

-- Example DELETE pattern is deliberately scoped and rolled back.
BEGIN;
DELETE FROM customer_feedback WHERE feedback_id=10;
ROLLBACK;
