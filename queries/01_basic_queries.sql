-- Basic SELECT statements
SELECT * FROM customers ORDER BY customer_id;
SELECT order_id, customer_id, created_at, service_type, order_status FROM orders ORDER BY created_at;
SELECT courier_id, full_name, employment_status FROM couriers;
SELECT zone_name, city, base_distance_km FROM delivery_zones WHERE active = TRUE;
SELECT delivery_id, order_id, delivery_status FROM deliveries ORDER BY delivery_id;
