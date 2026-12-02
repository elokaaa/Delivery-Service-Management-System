-- Additional business-rule constraints (run after loading sample data).
ALTER TABLE customer_addresses
  ADD CONSTRAINT chk_address_type CHECK (address_type IN ('home','work','other'));
ALTER TABLE couriers
  ADD CONSTRAINT chk_courier_status CHECK (employment_status IN ('active','inactive','suspended'));
ALTER TABLE vehicles
  ADD CONSTRAINT chk_vehicle_type CHECK (vehicle_type IN ('car','motorbike','bicycle','van'));
ALTER TABLE vehicles
  ADD CONSTRAINT chk_vehicle_capacity CHECK (capacity_kg > 0);
ALTER TABLE orders
  ADD CONSTRAINT chk_order_weight CHECK (package_weight_kg > 0);
ALTER TABLE orders
  ADD CONSTRAINT chk_service_type CHECK (service_type IN ('standard','express'));
ALTER TABLE orders
  ADD CONSTRAINT chk_order_status CHECK (order_status IN ('new','assigned','in_transit','delivered','delayed','cancelled'));
ALTER TABLE orders
  ADD CONSTRAINT chk_order_times CHECK (promised_at > created_at);
ALTER TABLE deliveries
  ADD CONSTRAINT chk_delivery_status CHECK (delivery_status IN ('assigned','picked_up','in_transit','delivered','delayed','cancelled'));
ALTER TABLE deliveries
  ADD CONSTRAINT chk_delivery_timestamps CHECK (
    delivered_at IS NULL OR picked_up_at IS NOT NULL AND delivered_at >= picked_up_at
  );
ALTER TABLE delivery_status_history
  ADD CONSTRAINT chk_history_status CHECK (status IN ('assigned','picked_up','in_transit','delivered','delayed','cancelled'));
ALTER TABLE delivery_prices
  ADD CONSTRAINT chk_prices_nonnegative CHECK (base_price >= 0 AND price_per_kg >= 0);
ALTER TABLE payments
  ADD CONSTRAINT chk_payment_amount CHECK (amount >= 0);
ALTER TABLE payments
  ADD CONSTRAINT chk_payment_method CHECK (payment_method IN ('cash','card','online'));
ALTER TABLE payments
  ADD CONSTRAINT chk_payment_status CHECK (payment_status IN ('pending','paid','failed','refunded'));
ALTER TABLE customer_feedback
  ADD CONSTRAINT chk_feedback_rating CHECK (rating BETWEEN 1 AND 5);
ALTER TABLE delivery_issues
  ADD CONSTRAINT chk_issue_status CHECK (resolution_status IN ('open','in_progress','resolved'));
ALTER TABLE courier_shifts
  ADD CONSTRAINT chk_shift_times CHECK (shift_end IS NULL OR shift_end > shift_start);

-- Helpful indexes for common joins and date-based reports.
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_zone_created ON orders(zone_id, created_at);
CREATE INDEX idx_deliveries_courier ON deliveries(courier_id);
CREATE INDEX idx_status_history_delivery_time ON delivery_status_history(delivery_id, status_time);
CREATE INDEX idx_payments_status ON payments(payment_status);
