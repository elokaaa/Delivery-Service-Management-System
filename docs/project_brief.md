# Project Brief — Delivery Service Management System

## 1. Overview
The project models an urban courier and express-delivery business. It provides a relational database for the operational lifecycle: accepting an order, selecting pickup and destination addresses, assigning a courier and vehicle, calculating a delivery price using a zone, tracking status changes, recording payment, and collecting customer feedback.

## 2. Problem statement
A delivery company needs consistent operational records. Keeping orders, couriers, pricing, payments, and complaints in separate spreadsheets makes it difficult to trace an order, calculate delivery performance, or understand demand by area.

## 3. Goal
Design and implement a normalized PostgreSQL database that supports the core delivery workflow and provides SQL-based operational analytics.

## 4. Objectives
- Store customer profiles and multiple customer addresses.
- Register couriers and the vehicles they use.
- Define delivery zones and price rules.
- Accept customer orders and create delivery records.
- Maintain a chronological delivery-status history.
- Record payments, courier shifts, customer ratings, and delivery issues.
- Produce management metrics using SQL.

## 5. Users and roles
- Dispatcher: reviews orders and assigns couriers.
- Courier manager: maintains courier, vehicle, and shift information.
- Finance operator: checks delivery prices and payments.
- Customer support: reviews feedback and delivery issues.
- Manager/analyst: monitors delivery speed, delays, courier activity, and regional demand.

## 6. Scope and assumptions
The database is a teaching prototype. Sample data is fictional. A delivery is considered delayed when its actual delivery timestamp is later than its promised timestamp. An average delivery duration is calculated from pickup to actual delivery. GPS coordinates and live route optimization are outside the current scope.

## 7. Expected outcome
A working relational schema with 13 required tables, integrity constraints, sample data, reusable SQL queries, an ER diagram, and a final report/presentation.
