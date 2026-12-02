# Database Documentation

## 1. Database overview
DBMS: PostgreSQL. The schema contains 13 normalized operational tables. Primary keys use `SERIAL`; foreign keys enforce relationships; `NUMERIC` stores money/weights; timestamps store operational events.

## 2. Table dictionary

| Table | Purpose | Main relationships |
|---|---|---|
| customers | Customer profiles | One-to-many customer_addresses, orders, feedback |
| customer_addresses | Pickup/destination addresses | Many-to-one customers |
| couriers | Courier staff | One-to-many deliveries, shifts; optional vehicle |
| vehicles | Courier transport | Optional many-to-one couriers; referenced by deliveries |
| delivery_zones | Service areas | One-to-many orders, prices, shifts |
| orders | Customer delivery requests | References customer, two addresses, zone |
| deliveries | Execution record for an order | One-to-one orders; references courier and vehicle |
| delivery_status_history | Chronological status events | Many-to-one deliveries |
| delivery_prices | Price rules by zone/service | Many-to-one delivery_zones |
| payments | Payment record per order | One-to-one orders |
| courier_shifts | Courier work periods | Many-to-one couriers and zones |
| customer_feedback | Rating and comment | One-to-one deliveries; references customer |
| delivery_issues | Problems and resolution state | Many-to-one deliveries |

## 3. Relationship rules
- A customer can save multiple addresses and place multiple orders.
- Each order has one pickup address, one destination address, and one delivery zone.
- An order can have at most one delivery record and one payment record in this prototype.
- A courier can complete many deliveries and work multiple shifts.
- A delivery can have many status-history events and issues, but at most one feedback record.
- A zone can have multiple price rules for different service types and effective dates.

## 4. Key integrity constraints
NOT NULL protects required fields; UNIQUE prevents duplicate phone numbers, plates, and duplicate one-to-one records; CHECK constraints validate ratings, weights, statuses, payment values, and timestamps; FOREIGN KEY constraints prevent orphan records.

## 5. Business definitions
- Completed delivery: `delivered_at IS NOT NULL`.
- Delivery duration: `delivered_at - picked_up_at`.
- Late delivery: `delivered_at > orders.promised_at`.
- Delayed percentage: late completed deliveries divided by all completed deliveries × 100.
- Courier activity: count of completed delivery records per courier.
- Regional demand: count of orders grouped by delivery zone.

## 6. Known limitations
The sample system does not implement live GPS tracking, route-distance calculation, automatic price calculation triggers, authentication, courier mobile interfaces, or real payment processing. `delivery_prices` stores pricing policy; the sample payment amounts are illustrative records.
