-- Filtering, sorting, ranges, and pattern matching
SELECT * FROM orders WHERE order_status = 'delivered';
SELECT * FROM orders WHERE created_at::date BETWEEN DATE '2026-11-01' AND DATE '2026-11-04';
SELECT * FROM orders WHERE package_weight_kg BETWEEN 2 AND 6 ORDER BY package_weight_kg;
SELECT * FROM customers WHERE full_name ILIKE 'a%';
SELECT * FROM deliveries WHERE delivered_at IS NULL;
SELECT * FROM delivery_issues WHERE resolution_status IN ('open','in_progress');
