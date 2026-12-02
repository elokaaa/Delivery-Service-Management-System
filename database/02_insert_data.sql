-- Fictional demonstration data. IDs are explicit for reproducibility.
INSERT INTO customers(customer_id,full_name,phone,email,registered_at) VALUES
(1,'Ayan Sarsembay','+77010000001','ayan@example.com','2026-10-01'),
(2,'Dana Omarova','+77010000002','dana@example.com','2026-10-03'),
(3,'Arman Bek','+77010000003','arman@example.com','2026-10-05'),
(4,'Aruzhan Nurlan','+77010000004','aruzhan@example.com','2026-10-08'),
(5,'Dias Kairat','+77010000005','dias@example.com','2026-10-10'),
(6,'Mira Toleu','+77010000006','mira@example.com','2026-10-12'),
(7,'Nursultan Ali','+77010000007','nursultan@example.com','2026-10-15'),
(8,'Madina Serik','+77010000008','madina@example.com','2026-10-17');

INSERT INTO customer_addresses(address_id,customer_id,city,street,building,apartment,address_type) VALUES
(1,1,'Almaty','Abay Avenue','10','12','home'),
(2,1,'Almaty','Dostyk Avenue','25','4','work'),
(3,2,'Almaty','Tole Bi Street','55','18','home'),
(4,2,'Almaty','Satpayev Street','90','21','work'),
(5,3,'Almaty','Furmanov Street','14','7','home'),
(6,4,'Almaty','Rozybakiev Street','100','33','home'),
(7,5,'Almaty','Al-Farabi Avenue','77','15','home'),
(8,6,'Almaty','Zharokov Street','31','8','home'),
(9,7,'Almaty','Seifullin Avenue','120','2','home'),
(10,8,'Almaty','Baitursynov Street','45','11','home');

INSERT INTO couriers(courier_id,full_name,phone,hire_date,employment_status) VALUES
(1,'Timur Akhmetov','+77021110001','2025-02-10','active'),
(2,'Ilyas Sadykov','+77021110002','2025-05-14','active'),
(3,'Maksat Zhan','+77021110003','2025-08-01','active'),
(4,'Adil Omar','+77021110004','2026-01-20','active'),
(5,'Ruslan Bek','+77021110005','2026-03-15','inactive');

INSERT INTO vehicles(vehicle_id,courier_id,vehicle_type,plate_number,capacity_kg) VALUES
(1,1,'car','KZ001AAA',500),(2,2,'motorbike','KZ002BBB',25),
(3,3,'bicycle','KZ003CCC',10),(4,4,'car','KZ004DDD',450),
(5,5,'van','KZ005EEE',900);

INSERT INTO delivery_zones(zone_id,zone_name,city,base_distance_km,active) VALUES
(1,'Central','Almaty',3.0,TRUE),(2,'North','Almaty',7.0,TRUE),
(3,'South','Almaty',9.0,TRUE),(4,'East','Almaty',6.0,TRUE);

INSERT INTO orders(order_id,customer_id,pickup_address_id,destination_address_id,zone_id,created_at,promised_at,package_weight_kg,service_type,order_status) VALUES
(1,1,1,2,1,'2026-11-01 08:00','2026-11-01 10:00',2.0,'express','delivered'),
(2,2,3,4,2,'2026-11-01 09:00','2026-11-01 12:00',5.0,'standard','delivered'),
(3,3,5,6,3,'2026-11-02 10:00','2026-11-02 13:00',1.5,'express','delivered'),
(4,4,6,7,4,'2026-11-02 11:00','2026-11-02 15:00',8.0,'standard','delivered'),
(5,5,7,8,1,'2026-11-03 08:30','2026-11-03 11:00',3.0,'standard','delivered'),
(6,6,8,9,2,'2026-11-03 12:00','2026-11-03 15:00',4.0,'express','delivered'),
(7,7,9,10,3,'2026-11-04 09:00','2026-11-04 12:00',6.0,'standard','delivered'),
(8,8,10,1,4,'2026-11-04 14:00','2026-11-04 18:00',2.5,'express','in_transit'),
(9,1,2,3,1,'2026-11-05 10:00','2026-11-05 14:00',1.0,'standard','delayed'),
(10,2,4,5,2,'2026-11-05 11:00','2026-11-05 16:00',7.0,'standard','delivered'),
(11,3,5,8,3,'2026-11-06 08:00','2026-11-06 12:00',2.0,'express','cancelled'),
(12,4,6,9,4,'2026-11-06 13:00','2026-11-06 17:00',3.5,'standard','delivered');

INSERT INTO deliveries(delivery_id,order_id,courier_id,vehicle_id,assigned_at,picked_up_at,delivered_at,delivery_status) VALUES
(1,1,1,1,'2026-11-01 08:10','2026-11-01 08:30','2026-11-01 09:40','delivered'),
(2,2,2,2,'2026-11-01 09:10','2026-11-01 09:40','2026-11-01 12:20','delivered'),
(3,3,3,3,'2026-11-02 10:10','2026-11-02 10:25','2026-11-02 12:40','delivered'),
(4,4,4,4,'2026-11-02 11:10','2026-11-02 11:45','2026-11-02 14:30','delivered'),
(5,5,1,1,'2026-11-03 08:40','2026-11-03 09:00','2026-11-03 10:50','delivered'),
(6,6,2,2,'2026-11-03 12:10','2026-11-03 12:30','2026-11-03 15:20','delivered'),
(7,7,3,3,'2026-11-04 09:10','2026-11-04 09:30','2026-11-04 12:30','delivered'),
(8,8,4,4,'2026-11-04 14:10','2026-11-04 14:40',NULL,'in_transit'),
(9,9,1,1,'2026-11-05 10:10','2026-11-05 10:30','2026-11-05 15:10','delayed'),
(10,10,2,2,'2026-11-05 11:10','2026-11-05 11:30','2026-11-05 15:40','delivered'),
(11,11,5,5,'2026-11-06 08:10',NULL,NULL,'cancelled'),
(12,12,4,4,'2026-11-06 13:10','2026-11-06 13:30','2026-11-06 16:30','delivered');

INSERT INTO delivery_status_history(delivery_id,status,status_time,comment) VALUES
(1,'assigned','2026-11-01 08:10','Courier assigned'),(1,'picked_up','2026-11-01 08:30','Package collected'),(1,'delivered','2026-11-01 09:40','Handed to recipient'),
(2,'assigned','2026-11-01 09:10','Courier assigned'),(2,'picked_up','2026-11-01 09:40','Package collected'),(2,'delivered','2026-11-01 12:20','Traffic delay'),
(3,'assigned','2026-11-02 10:10','Courier assigned'),(3,'picked_up','2026-11-02 10:25','Package collected'),(3,'delivered','2026-11-02 12:40','Handed to recipient'),
(4,'assigned','2026-11-02 11:10','Courier assigned'),(4,'picked_up','2026-11-02 11:45','Package collected'),(4,'delivered','2026-11-02 14:30','Handed to recipient'),
(5,'assigned','2026-11-03 08:40','Courier assigned'),(5,'picked_up','2026-11-03 09:00','Package collected'),(5,'delivered','2026-11-03 10:50','Handed to recipient'),
(6,'assigned','2026-11-03 12:10','Courier assigned'),(6,'picked_up','2026-11-03 12:30','Package collected'),(6,'delivered','2026-11-03 15:20','Completed'),
(7,'assigned','2026-11-04 09:10','Courier assigned'),(7,'picked_up','2026-11-04 09:30','Package collected'),(7,'delivered','2026-11-04 12:30','Completed'),
(8,'assigned','2026-11-04 14:10','Courier assigned'),(8,'picked_up','2026-11-04 14:40','Package collected'),
(9,'assigned','2026-11-05 10:10','Courier assigned'),(9,'picked_up','2026-11-05 10:30','Picked up late'),(9,'delayed','2026-11-05 15:10','Delivered after promised time'),
(10,'assigned','2026-11-05 11:10','Courier assigned'),(10,'picked_up','2026-11-05 11:30','Package collected'),(10,'delivered','2026-11-05 15:40','Completed'),
(11,'assigned','2026-11-06 08:10','Courier assigned'),(11,'cancelled','2026-11-06 08:45','Customer cancelled'),
(12,'assigned','2026-11-06 13:10','Courier assigned'),(12,'picked_up','2026-11-06 13:30','Package collected'),(12,'delivered','2026-11-06 16:30','Completed');

INSERT INTO delivery_prices(zone_id,service_type,base_price,price_per_kg,effective_from) VALUES
(1,'standard',700,100,'2026-01-01'),(1,'express',1200,150,'2026-01-01'),
(2,'standard',1000,120,'2026-01-01'),(2,'express',1600,170,'2026-01-01'),
(3,'standard',1200,130,'2026-01-01'),(3,'express',1800,180,'2026-01-01'),
(4,'standard',900,110,'2026-01-01'),(4,'express',1500,160,'2026-01-01');

INSERT INTO payments(order_id,amount,payment_method,payment_status,paid_at) VALUES
(1,1500,'card','paid','2026-11-01 09:40'),(2,1600,'cash','paid','2026-11-01 12:20'),
(3,2070,'card','paid','2026-11-02 12:40'),(4,1860,'cash','paid','2026-11-02 14:30'),
(5,1000,'card','paid','2026-11-03 10:50'),(6,2280,'card','paid','2026-11-03 15:20'),
(7,1980,'cash','paid','2026-11-04 12:30'),(8,1900,'card','pending',NULL),
(9,800,'cash','paid','2026-11-05 15:10'),(10,1840,'card','paid','2026-11-05 15:40'),
(11,0,'card','refunded','2026-11-06 08:45'),(12,1285,'card','paid','2026-11-06 16:30');

INSERT INTO courier_shifts(courier_id,shift_start,shift_end,shift_zone_id) VALUES
(1,'2026-11-01 08:00','2026-11-01 17:00',1),(2,'2026-11-01 09:00','2026-11-01 18:00',2),
(3,'2026-11-02 09:00','2026-11-02 17:00',3),(4,'2026-11-02 10:00','2026-11-02 19:00',4),
(1,'2026-11-03 08:00','2026-11-03 17:00',1),(2,'2026-11-03 11:00','2026-11-03 20:00',2),
(3,'2026-11-04 09:00','2026-11-04 17:00',3),(4,'2026-11-04 13:00','2026-11-04 21:00',4);

INSERT INTO customer_feedback(delivery_id,customer_id,rating,feedback_text,submitted_at) VALUES
(1,1,5,'Fast and polite courier','2026-11-01 10:00'),
(2,2,4,'Good service, slightly late','2026-11-01 12:40'),
(3,3,5,'Excellent express delivery','2026-11-02 13:00'),
(4,4,5,'Package arrived safely','2026-11-02 14:50'),
(5,5,4,'Everything was fine','2026-11-03 11:10'),
(6,6,3,'Could be faster','2026-11-03 15:40'),
(7,7,4,'Friendly courier','2026-11-04 12:50'),
(9,1,2,'Delivery was late','2026-11-05 15:30'),
(10,2,5,'Great experience','2026-11-05 16:00'),
(12,4,4,'Good delivery','2026-11-06 16:50');

INSERT INTO delivery_issues(delivery_id,issue_type,description,reported_at,resolution_status,resolved_at) VALUES
(2,'delay','Courier was delayed by traffic','2026-11-01 11:50','resolved','2026-11-01 12:30'),
(6,'communication','Customer could not reach courier','2026-11-03 14:00','resolved','2026-11-03 15:00'),
(9,'late_delivery','Delivery exceeded promised time','2026-11-05 14:30','open',NULL),
(11,'cancellation','Order cancelled by customer','2026-11-06 08:45','resolved','2026-11-06 09:00');
