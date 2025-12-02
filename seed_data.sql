-- =====================================================
-- VACATION RENTAL PLATFORM - SEED DATA
-- =====================================================
-- Author: John Denis Nyagah
-- Project: Database Development and Modelling - Phase 2
-- Database: MySQL 8.0+
-- Description:
--   This file contains the comprehensive seed data for the vacation 
--   rental database. It includes initial lookup table data and 
--   dummy data (20+ entries per table) to support 
--   testing and for the demonstration of the database functionality.
--
-- Usage:
--   1. Ensure database-schema.sql has been executed first
--   2. Run this file: SOURCE /path/to/seed_data.sql;
--   3. Verify data: SELECT COUNT(*) FROM tablename;
--
-- Note:
--   - UUIDs are pre-generated for consistency
--   - Data is inserted in dependency order (foreign keys)
--   - All dates use format: 'YYYY-MM-DD'
-- =====================================================

-- Select the database
USE vacation_rental;

-- =====================================================
-- REFERENCE DATA: Lookup Tables
-- =====================================================
-- The purpose is to pre-populate lookup tables with common values.
-- These tables have auto-increment or fixed codes as their Primary Keys (PKs).
-- =====================================================

-- Insert common roles
INSERT INTO ROLE (role_name) VALUES 
    ('Guest'),
    ('Host'),
    ('Admin'),
    ('SuperHost');

-- Insert common currencies (20+ entries for global coverage)
INSERT INTO CURRENCY (currency_code, name, symbol) VALUES 
    ('USD', 'US Dollar', '$'),
    ('EUR', 'Euro', '€'),
    ('GBP', 'British Pound', '£'),
    ('JPY', 'Japanese Yen', '¥'),
    ('CAD', 'Canadian Dollar', 'C$'),
    ('AUD', 'Australian Dollar', 'A$'),
    ('CHF', 'Swiss Franc', 'CHF'),
    ('CNY', 'Chinese Yuan', '¥'),
    ('SEK', 'Swedish Krona', 'kr'),
    ('NZD', 'New Zealand Dollar', 'NZ$'),
    ('MXN', 'Mexican Peso', 'Mex$'),
    ('SGD', 'Singapore Dollar', 'S$'),
    ('HKD', 'Hong Kong Dollar', 'HK$'),
    ('NOK', 'Norwegian Krone', 'kr'),
    ('KRW', 'South Korean Won', '₩'),
    ('TRY', 'Turkish Lira', '₺'),
    ('INR', 'Indian Rupee', '₹'),
    ('RUB', 'Russian Ruble', '₽'),
    ('BRL', 'Brazilian Real', 'R$'),
    ('ZAR', 'South African Rand', 'R'),
    ('DKK', 'Danish Krone', 'kr'),
    ('PLN', 'Polish Zloty', 'zł'),
    ('THB', 'Thai Baht', '฿'),
    ('IDR', 'Indonesian Rupiah', 'Rp'),
    ('HUF', 'Hungarian Forint', 'Ft'),
    ('CZK', 'Czech Koruna', 'Kč'),
    ('ILS', 'Israeli Shekel', '₪'),
    ('CLP', 'Chilean Peso', 'CLP$'),
    ('PHP', 'Philippine Peso', '₱'),
    ('AED', 'UAE Dirham', 'د.إ');

-- Insert property types (20+ entries for diverse property classifications)
INSERT INTO PROPERTYTYPE (name) VALUES 
    ('House'),
    ('Apartment'),
    ('Villa'),
    ('Condo'),
    ('Townhouse'),
    ('Cabin'),
    ('Cottage'),
    ('Loft'),
    ('Bungalow'),
    ('Chalet'),
    ('Studio'),
    ('Penthouse'),
    ('Farmhouse'),
    ('Castle'),
    ('Treehouse'),
    ('Boat'),
    ('Camper/RV'),
    ('Tent'),
    ('Igloo'),
    ('Yurt'),
    ('Mansion'),
    ('Guesthouse'),
    ('Hostel'),
    ('Resort'),
    ('Bed & Breakfast');

-- Insert room types (20+ entries for comprehensive accommodation options)
INSERT INTO ROOMTYPE (name) VALUES 
    ('Entire place'),
    ('Private room'),
    ('Shared room'),
    ('Hotel room'),
    ('Entire floor'),
    ('Entire villa'),
    ('Entire house'),
    ('Entire apartment'),
    ('Entire condo'),
    ('Entire cabin'),
    ('Entire cottage'),
    ('Entire loft'),
    ('Entire bungalow'),
    ('Private bedroom with shared bathroom'),
    ('Private bedroom with private bathroom'),
    ('Suite'),
    ('Deluxe room'),
    ('Studio apartment'),
    ('Duplex'),
    ('Penthouse suite'),
    ('Garden room'),
    ('Poolside room'),
    ('Beachfront room'),
    ('Mountain view room'),
    ('City view room');

-- Note: Cancellation policies now stored as ENUM in LISTING table
-- Valid values: 'Flexible', 'Moderate', 'Strict', 'Super Strict'

-- Insert seasons (20+ entries for granular pricing periods)
INSERT INTO SEASON (name, start_date, end_date) VALUES 
    ('Low Season', '2025-01-01', '2025-03-31'),
    ('Mid Season', '2025-04-01', '2025-05-31'),
    ('High Season', '2025-06-01', '2025-08-31'),
    ('Peak Season', '2025-12-15', '2025-12-31'),
    ('Winter Low', '2025-01-01', '2025-01-31'),
    ('Valentine Week', '2025-02-10', '2025-02-17'),
    ('Spring Break', '2025-03-15', '2025-03-30'),
    ('Easter Period', '2025-04-15', '2025-04-22'),
    ('May Holiday', '2025-05-01', '2025-05-05'),
    ('Summer Early', '2025-06-01', '2025-06-20'),
    ('Summer Peak', '2025-07-01', '2025-08-15'),
    ('Summer Late', '2025-08-16', '2025-08-31'),
    ('Fall Shoulder', '2025-09-01', '2025-09-30'),
    ('October Mid', '2025-10-01', '2025-10-31'),
    ('Thanksgiving Week', '2025-11-20', '2025-11-30'),
    ('Christmas Season', '2025-12-20', '2025-12-31'),
    ('New Year Week', '2025-12-28', '2026-01-05'),
    ('Winter Sports', '2025-01-15', '2025-03-15'),
    ('Beach Season', '2025-05-15', '2025-09-15'),
    ('Festival Season', '2025-07-15', '2025-08-31'),
    ('Autumn Colors', '2025-10-01', '2025-11-15'),
    ('Holiday Season', '2025-11-25', '2025-12-31'),
    ('Ski Season', '2025-12-01', '2026-03-31'),
    ('Summer Vacation', '2025-06-15', '2025-08-25'),
    ('Off Season', '2025-11-01', '2025-11-24');

-- Insert common amenities (20+ entries for comprehensive property features)
INSERT INTO AMENITY (name, category) VALUES 
    ('WiFi', 'Internet'),
    ('Air conditioning', 'Climate Control'),
    ('Heating', 'Climate Control'),
    ('Kitchen', 'Cooking'),
    ('Washer', 'Laundry'),
    ('Dryer', 'Laundry'),
    ('Free parking', 'Parking'),
    ('Pool', 'Outdoor'),
    ('Hot tub', 'Outdoor'),
    ('TV', 'Entertainment'),
    ('Workspace', 'Office'),
    ('Smoke alarm', 'Safety'),
    ('Carbon monoxide alarm', 'Safety'),
    ('Fire extinguisher', 'Safety'),
    ('Gym', 'Fitness'),
    ('BBQ grill', 'Outdoor'),
    ('Garden', 'Outdoor'),
    ('Balcony', 'Outdoor'),
    ('Patio', 'Outdoor'),
    ('Beach access', 'Location'),
    ('Lake access', 'Location'),
    ('Ski-in/Ski-out', 'Location'),
    ('EV charger', 'Parking'),
    ('Garage', 'Parking'),
    ('Elevator', 'Building'),
    ('Doorman', 'Building'),
    ('Smart TV', 'Entertainment'),
    ('Sound system', 'Entertainment'),
    ('Game console', 'Entertainment'),
    ('Piano', 'Entertainment'),
    ('Fireplace', 'Climate Control'),
    ('Coffee maker', 'Cooking'),
    ('Dishwasher', 'Cooking'),
    ('Microwave', 'Cooking'),
    ('Oven', 'Cooking'),
    ('Refrigerator', 'Cooking'),
    ('Wine glasses', 'Cooking'),
    ('First aid kit', 'Safety'),
    ('Security cameras', 'Safety'),
    ('Crib', 'Family'),
    ('High chair', 'Family'),
    ('Baby monitor', 'Family'),
    ('Board games', 'Entertainment'),
    ('Books', 'Entertainment'),
    ('Exercise equipment', 'Fitness'),
    ('Sauna', 'Wellness'),
    ('Steam room', 'Wellness'),
    ('Hammock', 'Outdoor'),
    ('Outdoor dining', 'Outdoor'),
    ('Mountain view', 'Views'),
    ('Ocean view', 'Views'),
    ('City view', 'Views');

-- =====================================================
-- TRANSACTIONAL DATA: Core Entities
-- =====================================================
-- Purpose: Populate main operational tables with realistic dummy data
-- Note: UUIDs are pre-generated for referential integrity
-- =====================================================

-- Insert countries (20+ entries with currency mapping)
INSERT INTO COUNTRY (country_code, name, currency_code, time_zone, continent) VALUES 
    ('US', 'United States', 'USD', 'America/New_York', 'North America'),
    ('GB', 'United Kingdom', 'GBP', 'Europe/London', 'Europe'),
    ('FR', 'France', 'EUR', 'Europe/Paris', 'Europe'),
    ('DE', 'Germany', 'EUR', 'Europe/Berlin', 'Europe'),
    ('ES', 'Spain', 'EUR', 'Europe/Madrid', 'Europe'),
    ('IT', 'Italy', 'EUR', 'Europe/Rome', 'Europe'),
    ('CA', 'Canada', 'CAD', 'America/Toronto', 'North America'),
    ('AU', 'Australia', 'AUD', 'Australia/Sydney', 'Oceania'),
    ('JP', 'Japan', 'JPY', 'Asia/Tokyo', 'Asia'),
    ('CN', 'China', 'CNY', 'Asia/Shanghai', 'Asia'),
    ('MX', 'Mexico', 'MXN', 'America/Mexico_City', 'North America'),
    ('BR', 'Brazil', 'BRL', 'America/Sao_Paulo', 'South America'),
    ('NL', 'Netherlands', 'EUR', 'Europe/Amsterdam', 'Europe'),
    ('CH', 'Switzerland', 'CHF', 'Europe/Zurich', 'Europe'),
    ('SE', 'Sweden', 'SEK', 'Europe/Stockholm', 'Europe'),
    ('NZ', 'New Zealand', 'NZD', 'Pacific/Auckland', 'Oceania'),
    ('SG', 'Singapore', 'SGD', 'Asia/Singapore', 'Asia'),
    ('HK', 'Hong Kong', 'HKD', 'Asia/Hong_Kong', 'Asia'),
    ('NO', 'Norway', 'NOK', 'Europe/Oslo', 'Europe'),
    ('KR', 'South Korea', 'KRW', 'Asia/Seoul', 'Asia'),
    ('TR', 'Turkey', 'TRY', 'Europe/Istanbul', 'Europe'),
    ('IN', 'India', 'INR', 'Asia/Kolkata', 'Asia'),
    ('RU', 'Russia', 'RUB', 'Europe/Moscow', 'Europe'),
    ('ZA', 'South Africa', 'ZAR', 'Africa/Johannesburg', 'Africa'),
    ('DK', 'Denmark', 'DKK', 'Europe/Copenhagen', 'Europe'),
    ('PL', 'Poland', 'PLN', 'Europe/Warsaw', 'Europe'),
    ('TH', 'Thailand', 'THB', 'Asia/Bangkok', 'Asia'),
    ('ID', 'Indonesia', 'IDR', 'Asia/Jakarta', 'Asia'),
    ('HU', 'Hungary', 'HUF', 'Europe/Budapest', 'Europe'),
    ('CZ', 'Czech Republic', 'CZK', 'Europe/Prague', 'Europe'),
    ('IL', 'Israel', 'ILS', 'Asia/Jerusalem', 'Asia'),
    ('CL', 'Chile', 'CLP', 'America/Santiago', 'South America'),
    ('PH', 'Philippines', 'PHP', 'Asia/Manila', 'Asia'),
    ('AE', 'United Arab Emirates', 'AED', 'Asia/Dubai', 'Asia');

-- Insert cities (30+ entries across multiple countries)
INSERT INTO CITY (name, country_code) VALUES 
    -- United States
    ('New York', 'US'),
    ('Los Angeles', 'US'),
    ('San Francisco', 'US'),
    ('Miami', 'US'),
    ('Chicago', 'US'),
    ('Seattle', 'US'),
    ('Boston', 'US'),
    ('Las Vegas', 'US'),
    -- United Kingdom
    ('London', 'GB'),
    ('Manchester', 'GB'),
    ('Edinburgh', 'GB'),
    -- France
    ('Paris', 'FR'),
    ('Nice', 'FR'),
    ('Lyon', 'FR'),
    ('Marseille', 'FR'),
    -- Germany
    ('Berlin', 'DE'),
    ('Munich', 'DE'),
    ('Hamburg', 'DE'),
    -- Spain
    ('Barcelona', 'ES'),
    ('Madrid', 'ES'),
    ('Seville', 'ES'),
    ('Valencia', 'ES'),
    -- Italy
    ('Rome', 'IT'),
    ('Florence', 'IT'),
    ('Venice', 'IT'),
    ('Milan', 'IT'),
    -- Canada
    ('Toronto', 'CA'),
    ('Vancouver', 'CA'),
    ('Montreal', 'CA'),
    -- Australia
    ('Sydney', 'AU'),
    ('Melbourne', 'AU'),
    ('Brisbane', 'AU'),
    -- Japan
    ('Tokyo', 'JP'),
    ('Kyoto', 'JP'),
    ('Osaka', 'JP'),
    -- Other major cities
    ('Amsterdam', 'NL'),
    ('Zurich', 'CH'),
    ('Stockholm', 'SE'),
    ('Singapore', 'SG'),
    ('Dubai', 'AE'),
    ('Mexico City', 'MX'),
    ('Rio de Janeiro', 'BR'),
    ('Bangkok', 'TH'),
    ('Hong Kong', 'HK'),
    ('Seoul', 'KR'),
    ('Copenhagen', 'DK'),
    ('Prague', 'CZ'),
    ('Auckland', 'NZ'),
    ('Cape Town', 'ZA');

-- Insert streets (30+ entries distributed across cities)
-- Note: city_id values are based on auto-increment order from CITY inserts above
INSERT INTO STREET (name, city_id) VALUES 
    -- New York (city_id = 1)
    ('5th Avenue', 1),
    ('Broadway', 1),
    ('Park Avenue', 1),
    -- Los Angeles (city_id = 2)
    ('Sunset Boulevard', 2),
    ('Hollywood Boulevard', 2),
    ('Rodeo Drive', 2),
    -- San Francisco (city_id = 3)
    ('Market Street', 3),
    ('Lombard Street', 3),
    ('Fisherman''s Wharf', 3),
    -- Miami (city_id = 4)
    ('Ocean Drive', 4),
    ('Collins Avenue', 4),
    -- London (city_id = 9)
    ('Oxford Street', 9),
    ('Baker Street', 9),
    ('Abbey Road', 9),
    -- Paris (city_id = 12)
    ('Champs-Élysées', 12),
    ('Rue de Rivoli', 12),
    ('Boulevard Saint-Germain', 12),
    -- Barcelona (city_id = 19)
    ('La Rambla', 19),
    ('Passeig de Gràcia', 19),
    -- Rome (city_id = 23)
    ('Via del Corso', 23),
    ('Via Veneto', 23),
    -- Tokyo (city_id = 33)
    ('Shibuya Crossing', 33),
    ('Ginza Street', 33),
    -- Sydney (city_id = 30)
    ('George Street', 30),
    ('Bondi Beach Road', 30),
    -- Amsterdam (city_id = 36)
    ('Damrak', 36),
    ('Kalverstraat', 36),
    -- Dubai (city_id = 40)
    ('Sheikh Zayed Road', 40),
    ('Jumeirah Beach Road', 40),
    -- Other cities
    ('Magnificent Mile', 5),
    ('Pike Place', 6),
    ('Newbury Street', 7),
    ('Las Vegas Strip', 8),
    ('Deansgate', 10),
    ('Royal Mile', 11),
    ('Promenade des Anglais', 13),
    ('Marienplatz', 17),
    ('La Rambla del Raval', 19),
    ('Ponte Vecchio', 24),
    ('Yonge Street', 27),
    ('Granville Street', 28),
    ('Orchard Road', 39);

-- Insert users (30+ entries with mix of guests and hosts)
-- Note: Password hashes are bcrypt examples (use proper hashing in production)
-- UUIDs are pre-generated for consistency
INSERT INTO USER (user_id, referred_by_user_id, first_name, last_name, email, password_hash, contact_number, created_at, is_active) VALUES 
    ('a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', NULL, 'Sarah', 'Johnson', 'sarah.johnson@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0101', '2024-01-15 10:30:00', 1),
    ('b2c3d4e5-f6a7-4b5c-9d0e-2f3a4b5c6d7e', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 'Michael', 'Chen', 'michael.chen@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0102', '2024-01-20 14:45:00', 1),
    ('c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', NULL, 'Emma', 'Williams', 'emma.williams@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+44-20-5550103', '2024-02-01 09:15:00', 1),
    ('d4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', NULL, 'James', 'Martinez', 'james.martinez@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0104', '2024-02-10 16:20:00', 1),
    ('e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 'Olivia', 'Garcia', 'olivia.garcia@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+34-91-5550105', '2024-02-15 11:30:00', 1),
    ('f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', NULL, 'William', 'Brown', 'william.brown@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0106', '2024-03-01 08:00:00', 1),
    ('a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', NULL, 'Sophia', 'Davis', 'sophia.davis@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+33-1-5550107', '2024-03-05 13:45:00', 1),
    ('b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 'Liam', 'Miller', 'liam.miller@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+61-2-5550108', '2024-03-12 10:20:00', 1),
    ('c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', NULL, 'Ava', 'Wilson', 'ava.wilson@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0109', '2024-03-18 15:10:00', 1),
    ('d0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', NULL, 'Noah', 'Moore', 'noah.moore@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+49-30-5550110', '2024-03-25 09:30:00', 1),
    ('e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', NULL, 'Isabella', 'Taylor', 'isabella.taylor@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0111', '2024-04-02 12:00:00', 1),
    ('f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', 'f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 'Mason', 'Anderson', 'mason.anderson@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+81-3-5550112', '2024-04-08 14:25:00', 1),
    ('a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', NULL, 'Mia', 'Thomas', 'mia.thomas@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0113', '2024-04-15 11:15:00', 1),
    ('b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', NULL, 'Ethan', 'Jackson', 'ethan.jackson@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0114', '2024-04-20 16:40:00', 1),
    ('c5d6e7f8-a9b0-4c5d-2e3f-5a6b7c8d9e0f', NULL, 'Charlotte', 'White', 'charlotte.white@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+41-44-5550115', '2024-04-28 10:05:00', 1),
    ('d6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', NULL, 'Lucas', 'Harris', 'lucas.harris@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0116', '2024-05-05 13:50:00', 1),
    ('e7f8a9b0-c1d2-4e5f-4a5b-7c8d9e0f1a2b', 'b2c3d4e5-f6a7-4b5c-9d0e-2f3a4b5c6d7e', 'Amelia', 'Martin', 'amelia.martin@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+46-8-5550117', '2024-05-12 09:20:00', 1),
    ('f8a9b0c1-d2e3-4f5a-5b6c-8d9e0f1a2b3c', NULL, 'Benjamin', 'Thompson', 'benjamin.thompson@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0118', '2024-05-18 15:35:00', 1),
    ('a9b0c1d2-e3f4-4a5b-6c7d-9e0f1a2b3c4d', NULL, 'Harper', 'Lee', 'harper.lee@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+65-5550119', '2024-05-25 11:45:00', 1),
    ('b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', NULL, 'Alexander', 'Walker', 'alexander.walker@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0120', '2024-06-01 08:15:00', 1),
    ('c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', NULL, 'Evelyn', 'Hall', 'evelyn.hall@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+971-4-5550121', '2024-06-08 14:00:00', 1),
    ('d2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', NULL, 'Sebastian', 'Allen', 'sebastian.allen@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+52-55-5550122', '2024-06-15 10:30:00', 1),
    ('e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'Abigail', 'Young', 'abigail.young@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+55-21-5550123', '2024-06-22 16:20:00', 1),
    ('f4a5b6c7-d8e9-4f5a-1b2c-4d5e6f7a8b9c', NULL, 'Henry', 'King', 'henry.king@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+66-2-5550124', '2024-07-01 12:10:00', 1),
    ('a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', NULL, 'Ella', 'Wright', 'ella.wright@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+852-5550125', '2024-07-08 09:40:00', 1),
    ('b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', NULL, 'Jackson', 'Lopez', 'jackson.lopez@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+82-2-5550126', '2024-07-15 15:55:00', 1),
    ('c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', NULL, 'Scarlett', 'Hill', 'scarlett.hill@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+45-5550127', '2024-07-22 11:25:00', 1),
    ('d8e9f0a1-b2c3-4d5e-5f6a-8b9c0d1e2f3a', NULL, 'Daniel', 'Scott', 'daniel.scott@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+420-2-5550128', '2024-07-29 13:15:00', 1),
    ('e9f0a1b2-c3d4-4e5f-6a7b-9c0d1e2f3a4b', NULL, 'Victoria', 'Green', 'victoria.green@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+64-9-5550129', '2024-08-05 10:05:00', 1),
    ('f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', NULL, 'Matthew', 'Adams', 'matthew.adams@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+27-21-5550130', '2024-08-12 14:50:00', 1),
    ('a1a2a3a4-a5a6-4a5b-8c9d-1e2f3a4b5c99', NULL, 'Admin', 'User', 'admin@vacation-rental.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzNW6NwKpe', '+1-555-0001', '2024-01-01 00:00:00', 1);

-- Insert user profiles (31 entries matching all users)
INSERT INTO PROFILE (user_id, bio, birthdate, government_id_verified, profile_image_url) VALUES 
    ('a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 'Passionate traveler and photographer. Love exploring new cultures and meeting locals.', '1988-03-15', 1, 'https://cdn.vacation-rental.com/profiles/sarah-j.jpg'),
    ('b2c3d4e5-f6a7-4b5c-9d0e-2f3a4b5c6d7e', 'Tech entrepreneur and digital nomad. Hosting properties in San Francisco and Tokyo.', '1985-07-22', 1, 'https://cdn.vacation-rental.com/profiles/michael-c.jpg'),
    ('c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 'Art history teacher. Love hosting guests in my London flat.', '1990-11-08', 1, 'https://cdn.vacation-rental.com/profiles/emma-w.jpg'),
    ('d4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', 'Surfer and beach lover. Sharing my Miami beachfront condo.', '1992-05-30', 1, 'https://cdn.vacation-rental.com/profiles/james-m.jpg'),
    ('e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 'Chef and foodie. Exploring culinary traditions around the world.', '1987-09-12', 1, 'https://cdn.vacation-rental.com/profiles/olivia-g.jpg'),
    ('f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 'Real estate investor with properties in major US cities.', '1983-02-18', 1, 'https://cdn.vacation-rental.com/profiles/william-b.jpg'),
    ('a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'Fashion designer based in Paris. Love hosting creative people.', '1991-06-25', 1, 'https://cdn.vacation-rental.com/profiles/sophia-d.jpg'),
    ('b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'Wildlife photographer. Hosting a unique cabin in the Australian outback.', '1989-12-03', 1, 'https://cdn.vacation-rental.com/profiles/liam-m.jpg'),
    ('c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'Yoga instructor and wellness coach. Peaceful retreat in California.', '1993-08-19', 0, 'https://cdn.vacation-rental.com/profiles/ava-w.jpg'),
    ('d0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', 'Architect with a passion for modern design. Berlin apartment available.', '1986-04-07', 1, 'https://cdn.vacation-rental.com/profiles/noah-m.jpg'),
    ('e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 'Mountain guide and ski instructor. Chalet in the Swiss Alps.', '1984-01-14', 1, 'https://cdn.vacation-rental.com/profiles/isabella-t.jpg'),
    ('f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', 'Software engineer and gaming enthusiast. Tokyo apartment near Akihabara.', '1994-10-28', 1, 'https://cdn.vacation-rental.com/profiles/mason-a.jpg'),
    ('a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 'Marine biologist studying coral reefs. Coastal villa in Florida.', '1990-07-11', 0, 'https://cdn.vacation-rental.com/profiles/mia-t.jpg'),
    ('b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 'Musician and music producer. Loft in Nashville with recording studio.', '1988-03-05', 1, 'https://cdn.vacation-rental.com/profiles/ethan-j.jpg'),
    ('c5d6e7f8-a9b0-4c5d-2e3f-5a6b7c8d9e0f', 'Luxury travel consultant. Multiple high-end properties in Switzerland.', '1982-11-20', 1, 'https://cdn.vacation-rental.com/profiles/charlotte-w.jpg'),
    ('d6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'Adventure sports enthusiast. Hosting near national parks.', '1991-09-02', 0, 'https://cdn.vacation-rental.com/profiles/lucas-h.jpg'),
    ('e7f8a9b0-c1d2-4e5f-4a5b-7c8d9e0f1a2b', 'Historian and tour guide. Apartment in Stockholm old town.', '1987-05-16', 1, 'https://cdn.vacation-rental.com/profiles/amelia-m.jpg'),
    ('f8a9b0c1-d2e3-4f5a-5b6c-8d9e0f1a2b3c', 'Wine sommelier. Vineyard cottage in Napa Valley.', '1985-12-09', 1, 'https://cdn.vacation-rental.com/profiles/benjamin-t.jpg'),
    ('a9b0c1d2-e3f4-4a5b-6c7d-9e0f1a2b3c4d', 'Entrepreneur with properties in Singapore and Hong Kong.', '1989-08-24', 1, 'https://cdn.vacation-rental.com/profiles/harper-l.jpg'),
    ('b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', 'Retired pilot. Seaside condo in Miami Beach.', '1978-02-14', 1, 'https://cdn.vacation-rental.com/profiles/alexander-w.jpg'),
    ('c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 'Interior designer specializing in luxury homes. Dubai penthouse.', '1990-06-30', 1, 'https://cdn.vacation-rental.com/profiles/evelyn-h.jpg'),
    ('d2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'Culture and language teacher. Hosting in Mexico City.', '1992-04-18', 0, 'https://cdn.vacation-rental.com/profiles/sebastian-a.jpg'),
    ('e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', 'Travel blogger with 100k+ followers. Beachfront property in Rio.', '1993-10-07', 1, 'https://cdn.vacation-rental.com/profiles/abigail-y.jpg'),
    ('f4a5b6c7-d8e9-4f5a-1b2c-4d5e6f7a8b9c', 'Traditional Thai cooking instructor. Bangkok city center apartment.', '1986-07-21', 1, 'https://cdn.vacation-rental.com/profiles/henry-k.jpg'),
    ('a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'Finance professional. Modern apartment in Hong Kong.', '1988-01-12', 1, 'https://cdn.vacation-rental.com/profiles/ella-w.jpg'),
    ('b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'K-pop enthusiast and tour operator. Seoul apartment near Gangnam.', '1995-09-29', 1, 'https://cdn.vacation-rental.com/profiles/jackson-l.jpg'),
    ('c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'Sustainable living advocate. Eco-friendly home in Copenhagen.', '1991-03-16', 1, 'https://cdn.vacation-rental.com/profiles/scarlett-h.jpg'),
    ('d8e9f0a1-b2c3-4d5e-5f6a-8b9c0d1e2f3a', 'Beer brewer and pub owner. Apartment in Prague near Old Town.', '1987-11-08', 1, 'https://cdn.vacation-rental.com/profiles/daniel-s.jpg'),
    ('e9f0a1b2-c3d4-4e5f-6a7b-9c0d1e2f3a4b', 'Adventure tour operator. Lodge near Queenstown, New Zealand.', '1989-05-25', 1, 'https://cdn.vacation-rental.com/profiles/victoria-g.jpg'),
    ('f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'Safari guide. Beach house in Cape Town with ocean views.', '1984-08-13', 1, 'https://cdn.vacation-rental.com/profiles/matthew-a.jpg'),
    ('a1a2a3a4-a5a6-4a5b-8c9d-1e2f3a4b5c99', 'Platform administrator. Ensuring quality and safety for all users.', '1980-01-01', 1, 'https://cdn.vacation-rental.com/profiles/admin.jpg');

-- Insert user roles (40+ entries showing users with multiple roles)
-- Note: role_id values are: 1=Guest, 2=Host, 3=Admin, 4=SuperHost
INSERT INTO USERROLE (user_id, role_id, assigned_at) VALUES 
    -- Admin user
    ('a1a2a3a4-a5a6-4a5b-8c9d-1e2f3a4b5c99', 3, '2024-01-01 00:00:00'),
    -- Users who are both guests and hosts
    ('a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 1, '2024-01-15 10:30:00'),
    ('a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 2, '2024-02-20 14:00:00'),
    ('b2c3d4e5-f6a7-4b5c-9d0e-2f3a4b5c6d7e', 1, '2024-01-20 14:45:00'),
    ('b2c3d4e5-f6a7-4b5c-9d0e-2f3a4b5c6d7e', 4, '2024-05-15 09:30:00'),
    ('c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 1, '2024-02-01 09:15:00'),
    ('c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 2, '2024-03-10 11:00:00'),
    ('d4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', 1, '2024-02-10 16:20:00'),
    ('d4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', 2, '2024-04-05 10:15:00'),
    ('e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 1, '2024-02-15 11:30:00'),
    ('f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 2, '2024-03-01 08:00:00'),
    ('f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 4, '2024-06-20 13:45:00'),
    ('a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 1, '2024-03-05 13:45:00'),
    ('a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 2, '2024-04-12 16:30:00'),
    ('b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 1, '2024-03-12 10:20:00'),
    ('b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 2, '2024-05-01 09:00:00'),
    ('c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 1, '2024-03-18 15:10:00'),
    ('d0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', 1, '2024-03-25 09:30:00'),
    ('d0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', 2, '2024-04-18 14:20:00'),
    ('e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 2, '2024-04-02 12:00:00'),
    ('e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 4, '2024-07-10 10:30:00'),
    ('f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', 1, '2024-04-08 14:25:00'),
    ('f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', 2, '2024-05-20 11:15:00'),
    ('a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 1, '2024-04-15 11:15:00'),
    ('b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 1, '2024-04-20 16:40:00'),
    ('b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 2, '2024-06-01 13:00:00'),
    ('c5d6e7f8-a9b0-4c5d-2e3f-5a6b7c8d9e0f', 2, '2024-04-28 10:05:00'),
    ('c5d6e7f8-a9b0-4c5d-2e3f-5a6b7c8d9e0f', 4, '2024-08-05 15:20:00'),
    ('d6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 1, '2024-05-05 13:50:00'),
    ('e7f8a9b0-c1d2-4e5f-4a5b-7c8d9e0f1a2b', 1, '2024-05-12 09:20:00'),
    ('e7f8a9b0-c1d2-4e5f-4a5b-7c8d9e0f1a2b', 2, '2024-06-15 10:45:00'),
    ('f8a9b0c1-d2e3-4f5a-5b6c-8d9e0f1a2b3c', 2, '2024-05-18 15:35:00'),
    ('a9b0c1d2-e3f4-4a5b-6c7d-9e0f1a2b3c4d', 1, '2024-05-25 11:45:00'),
    ('a9b0c1d2-e3f4-4a5b-6c7d-9e0f1a2b3c4d', 2, '2024-07-01 09:30:00'),
    ('b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', 1, '2024-06-01 08:15:00'),
    ('b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', 2, '2024-06-25 14:00:00'),
    ('c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 2, '2024-06-08 14:00:00'),
    ('d2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 1, '2024-06-15 10:30:00'),
    ('e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', 1, '2024-06-22 16:20:00'),
    ('e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', 2, '2024-07-18 12:30:00'),
    ('f4a5b6c7-d8e9-4f5a-1b2c-4d5e6f7a8b9c', 2, '2024-07-01 12:10:00'),
    ('a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 1, '2024-07-08 09:40:00'),
    ('b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 1, '2024-07-15 15:55:00'),
    ('b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 2, '2024-08-10 11:20:00'),
    ('c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 2, '2024-07-22 11:25:00'),
    ('d8e9f0a1-b2c3-4d5e-5f6a-8b9c0d1e2f3a', 1, '2024-07-29 13:15:00'),
    ('d8e9f0a1-b2c3-4d5e-5f6a-8b9c0d1e2f3a', 2, '2024-08-20 16:00:00'),
    ('e9f0a1b2-c3d4-4e5f-6a7b-9c0d1e2f3a4b', 2, '2024-08-05 10:05:00'),
    ('f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 1, '2024-08-12 14:50:00'),
    ('f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 2, '2024-08-28 09:15:00');

-- Insert addresses (30+ entries distributed across cities)
-- Note: street_id and city_id values reference previous inserts
INSERT INTO ADDRESS (address_id, address_line1, address_line2, postal_code, street_id, city_id, country_code) VALUES 
    ('addr-0001-0001-0001-000000000001', '123 5th Avenue', 'Apt 5B', '10001', 1, 1, 'US'),
    ('addr-0002-0002-0002-000000000002', '456 Broadway', 'Suite 12', '10012', 2, 1, 'US'),
    ('addr-0003-0003-0003-000000000003', '789 Park Avenue', NULL, '10021', 3, 1, 'US'),
    ('addr-0004-0004-0004-000000000004', '2001 Sunset Boulevard', 'Unit 3A', '90026', 4, 2, 'US'),
    ('addr-0005-0005-0005-000000000005', '1500 Hollywood Boulevard', NULL, '90028', 5, 2, 'US'),
    ('addr-0006-0006-0006-000000000006', '9876 Rodeo Drive', 'Penthouse', '90210', 6, 2, 'US'),
    ('addr-0007-0007-0007-000000000007', '555 Market Street', 'Floor 8', '94102', 7, 3, 'US'),
    ('addr-0008-0008-0008-000000000008', '1 Lombard Street', 'Apt 2C', '94133', 8, 3, 'US'),
    ('addr-0009-0009-0009-000000000009', '42 Fisherman''s Wharf', NULL, '94133', 9, 3, 'US'),
    ('addr-0010-0010-0010-000000000010', '1200 Ocean Drive', 'Unit 405', '33139', 10, 4, 'US'),
    ('addr-0011-0011-0011-000000000011', '3500 Collins Avenue', 'Apt 1201', '33140', 11, 4, 'US'),
    ('addr-0012-0012-0012-000000000012', '100 Oxford Street', 'Flat 3', 'W1D 1LL', 12, 9, 'GB'),
    ('addr-0013-0013-0013-000000000013', '221 Baker Street', NULL, 'NW1 6XE', 13, 9, 'GB'),
    ('addr-0014-0014-0014-000000000014', '3 Abbey Road', 'Studio B', 'NW8 9AY', 14, 9, 'GB'),
    ('addr-0015-0015-0015-000000000015', '75 Champs-Élysées', 'Apt 6', '75008', 15, 12, 'FR'),
    ('addr-0016-0016-0016-000000000016', '150 Rue de Rivoli', NULL, '75001', 16, 12, 'FR'),
    ('addr-0017-0017-0017-000000000017', '88 Boulevard Saint-Germain', 'Floor 4', '75005', 17, 12, 'FR'),
    ('addr-0018-0018-0018-000000000018', '25 La Rambla', 'Apt 3B', '08002', 18, 19, 'ES'),
    ('addr-0019-0019-0019-000000000019', '99 Passeig de Gràcia', 'Penthouse', '08008', 19, 19, 'ES'),
    ('addr-0020-0020-0020-000000000020', '45 Via del Corso', 'Apt 2', '00186', 20, 23, 'IT'),
    ('addr-0021-0021-0021-000000000021', '12 Via Veneto', NULL, '00187', 21, 23, 'IT'),
    ('addr-0022-0022-0022-000000000022', '1-1-1 Shibuya Crossing', 'Tower 5F', '150-0002', 22, 33, 'JP'),
    ('addr-0023-0023-0023-000000000023', '4-5-6 Ginza Street', 'Apt 801', '104-0061', 23, 33, 'JP'),
    ('addr-0024-0024-0024-000000000024', '200 George Street', 'Unit 15', '2000', 24, 30, 'AU'),
    ('addr-0025-0025-0025-000000000025', '88 Bondi Beach Road', NULL, '2026', 25, 30, 'AU'),
    ('addr-0026-0026-0026-000000000026', '50 Damrak', 'Apt 3A', '1012 LK', 26, 36, 'NL'),
    ('addr-0027-0027-0027-000000000027', '120 Kalverstraat', 'Floor 2', '1012 PH', 27, 36, 'NL'),
    ('addr-0028-0028-0028-000000000028', 'Tower 1, Sheikh Zayed Road', 'Unit 2505', '00000', 28, 40, 'AE'),
    ('addr-0029-0029-0029-000000000029', '777 Jumeirah Beach Road', 'Villa 3', '00000', 29, 40, 'AE'),
    ('addr-0030-0030-0030-000000000030', '680 Magnificent Mile', 'Apt 1402', '60611', 30, 5, 'US'),
    ('addr-0031-0031-0031-000000000031', '1912 Pike Place', NULL, '98101', 31, 6, 'US'),
    ('addr-0032-0032-0032-000000000032', '200 Newbury Street', 'Unit 5', '02116', 32, 7, 'US'),
    ('addr-0033-0033-0033-000000000033', '3700 Las Vegas Strip', 'Suite 888', '89109', 33, 8, 'US'),
    ('addr-0034-0034-0034-000000000034', '45 Deansgate', 'Apt 12', 'M3 2AY', 34, 10, 'GB'),
    ('addr-0035-0035-0035-000000000035', '100 Royal Mile', NULL, 'EH1 1SG', 35, 11, 'GB');

-- Insert listings (30+ entries from various hosts)
-- Note: property_type_id and room_type_id reference lookup tables
-- Note: cancellation_policy uses ENUM values: 'Flexible', 'Moderate', 'Strict', 'Super Strict'
INSERT INTO LISTING (listing_id, host_user_id, address_id, property_type_id, room_type_id, title, description, capacity, bathrooms, bedrooms, base_price, created_at, cancellation_policy, is_active) VALUES 
    ('list-0001-0001-0001-000000000001', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 'addr-0001-0001-0001-000000000001', 2, 1, 'Stylish 5th Avenue Apartment', 'Modern 1-bedroom apartment in the heart of Manhattan with stunning city views.', 2, 1.0, 1, 250.00, '2024-02-01 10:00:00', 'Moderate', 1),
    ('list-0002-0002-0002-000000000002', 'b2c3d4e5-f6a7-4b5c-9d0e-2f3a4b5c6d7e', 'addr-0004-0004-0004-000000000004', 2, 7, 'LA Sunset View Apartment', 'Entire 2-bedroom apartment with balcony overlooking Sunset Boulevard.', 4, 2.0, 2, 180.00, '2024-02-15 14:30:00', 'Flexible', 1),
    ('list-0003-0003-0003-000000000003', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 'addr-0012-0012-0012-000000000012', 2, 2, 'Cozy London Flat Near Oxford Street', 'Private room in shared flat, perfect for solo travelers exploring London.', 1, 1.0, 1, 95.00, '2024-03-01 09:15:00', 'Moderate', 1),
    ('list-0004-0004-0004-000000000004', 'd4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', 'addr-0010-0010-0010-000000000010', 3, 1, 'Miami Beach Luxury Villa', 'Spectacular 4-bedroom beachfront villa with private pool and ocean views.', 8, 3.0, 4, 550.00, '2024-03-10 11:20:00', 'Strict', 1),
    ('list-0005-0005-0005-000000000005', 'f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 'addr-0006-0006-0006-000000000006', 8, 20, 'Rodeo Drive Penthouse', 'Luxurious penthouse with panoramic LA views, 3 bedrooms, modern amenities.', 6, 2.5, 3, 750.00, '2024-03-20 16:45:00', 'Super Strict', 1),
    ('list-0006-0006-0006-000000000006', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'addr-0015-0015-0015-000000000015', 2, 1, 'Champs-Élysées Parisian Charm', 'Elegant 2-bedroom apartment on the famous Champs-Élysées avenue.', 4, 1.5, 2, 320.00, '2024-04-01 10:30:00', 'Moderate', 1),
    ('list-0007-0007-0007-000000000007', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'addr-0025-0025-0025-000000000025', 6, 10, 'Bondi Beach Cabin Retreat', 'Charming beachside cabin steps from Bondi Beach, perfect for surfers.', 3, 1.0, 2, 165.00, '2024-04-10 13:00:00', 'Flexible', 1),
    ('list-0008-0008-0008-000000000008', 'd0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', 'addr-0020-0020-0020-000000000020', 2, 8, 'Rome City Center Apartment', 'Entire apartment in historic Rome, walking distance to Colosseum.', 3, 1.0, 1, 145.00, '2024-04-20 09:45:00', 'Moderate', 1),
    ('list-0009-0009-0009-000000000009', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 'addr-0016-0016-0016-000000000016', 10, 1, 'Alpine Chalet near Paris', 'Cozy mountain chalet with fireplace, 3 bedrooms, ski-in/ski-out access.', 6, 2.0, 3, 280.00, '2024-05-01 11:00:00', 'Strict', 1),
    ('list-0010-0010-0010-000000000010', 'f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', 'addr-0022-0022-0022-000000000022', 2, 11, 'Tokyo Shibuya Modern Loft', 'Stylish loft in vibrant Shibuya, walkable to all major attractions.', 4, 1.5, 2, 210.00, '2024-05-10 15:20:00', 'Moderate', 1),
    ('list-0011-0011-0011-000000000011', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 'addr-0031-0031-0031-000000000031', 7, 10, 'Seattle Pike Place Cottage', 'Quaint cottage near Pike Place Market, 1 bedroom, full kitchen.', 2, 1.0, 1, 125.00, '2024-05-20 10:15:00', 'Flexible', 1),
    ('list-0012-0012-0012-000000000012', 'c5d6e7f8-a9b0-4c5d-2e3f-5a6b7c8d9e0f', 'addr-0017-0017-0017-000000000017', 3, 6, 'Paris Saint-Germain Villa', 'Stunning 5-bedroom villa with garden and terrace in exclusive area.', 10, 4.0, 5, 890.00, '2024-06-01 14:00:00', 'Super Strict', 1),
    ('list-0013-0013-0013-000000000013', 'e7f8a9b0-c1d2-4e5f-4a5b-7c8d9e0f1a2b', 'addr-0026-0026-0026-000000000026', 2, 1, 'Amsterdam Canal View Apartment', 'Charming apartment overlooking famous Amsterdam canals, 1 bedroom.', 2, 1.0, 1, 155.00, '2024-06-10 09:30:00', 'Moderate', 1),
    ('list-0014-0014-0014-000000000014', 'f8a9b0c1-d2e3-4f5a-5b6c-8d9e0f1a2b3c', 'addr-0032-0032-0032-000000000032', 2, 1, 'Boston Newbury Street Condo', 'Modern 2-bedroom condo in Back Bay, close to shops and restaurants.', 4, 2.0, 2, 195.00, '2024-06-15 16:00:00', 'Moderate', 1),
    ('list-0015-0015-0015-000000000015', 'a9b0c1d2-e3f4-4a5b-6c7d-9e0f1a2b3c4d', 'addr-0023-0023-0023-000000000023', 2, 18, 'Ginza Studio - Tokyo', 'Compact studio apartment in upscale Ginza district, perfect for business.', 2, 1.0, 0, 135.00, '2024-06-20 11:45:00', 'Flexible', 1),
    ('list-0016-0016-0016-000000000016', 'b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', 'addr-0011-0011-0011-000000000011', 4, 1, 'Miami Beach Oceanfront Condo', 'Luxury 3-bedroom condo with direct beach access and resort amenities.', 6, 2.5, 3, 425.00, '2024-06-25 13:20:00', 'Strict', 1),
    ('list-0017-0017-0017-000000000017', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 'addr-0028-0028-0028-000000000028', 8, 20, 'Dubai Sky Penthouse', 'Ultra-luxury penthouse in Burj Khalifa area, 4 bedrooms, infinity pool.', 8, 3.5, 4, 1200.00, '2024-07-01 10:00:00', 'Super Strict', 1),
    ('list-0018-0018-0018-000000000018', 'e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', 'addr-0029-0029-0029-000000000029', 3, 6, 'Jumeirah Beach Villa', 'Beachfront villa with private beach access, 3 bedrooms, modern design.', 6, 3.0, 3, 680.00, '2024-07-05 14:30:00', 'Strict', 1),
    ('list-0019-0019-0019-000000000019', 'f4a5b6c7-d8e9-4f5a-1b2c-4d5e6f7a8b9c', 'addr-0030-0030-0030-000000000030', 2, 1, 'Chicago Magnificent Mile Apartment', 'Downtown Chicago 2-bedroom with lake views and premium amenities.', 4, 2.0, 2, 220.00, '2024-07-10 09:15:00', 'Moderate', 1),
    ('list-0020-0020-0020-000000000020', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'addr-0024-0024-0024-000000000024', 2, 1, 'Sydney Harbour View Apartment', 'Stunning harbour views from this 2-bedroom Sydney apartment.', 4, 1.5, 2, 235.00, '2024-07-15 12:00:00', 'Moderate', 1),
    ('list-0021-0021-0021-000000000021', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'addr-0027-0027-0027-000000000027', 1, 7, 'Amsterdam City House', 'Traditional Dutch house in city center, 4 bedrooms, garden.', 8, 2.5, 4, 340.00, '2024-07-20 15:45:00', 'Flexible', 1),
    ('list-0022-0022-0022-000000000022', 'd8e9f0a1-b2c3-4d5e-5f6a-8b9c0d1e2f3a', 'addr-0018-0018-0018-000000000018', 2, 1, 'Barcelona La Rambla Apartment', 'Entire apartment on famous La Rambla, 2 bedrooms, balcony.', 4, 1.5, 2, 175.00, '2024-07-25 10:30:00', 'Moderate', 1),
    ('list-0023-0023-0023-000000000023', 'e9f0a1b2-c3d4-4e5f-6a7b-9c0d1e2f3a4b', 'addr-0019-0019-0019-000000000019', 8, 20, 'Barcelona Passeig Penthouse', 'Luxurious penthouse on Passeig de Gràcia, 3 bedrooms, rooftop terrace.', 6, 2.5, 3, 495.00, '2024-07-28 13:00:00', 'Strict', 1),
    ('list-0024-0024-0024-000000000024', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'addr-0021-0021-0021-000000000021', 2, 1, 'Rome Via Veneto Classic', 'Classic Italian apartment near Spanish Steps, 2 bedrooms.', 4, 2.0, 2, 190.00, '2024-08-01 11:20:00', 'Moderate', 1),
    ('list-0025-0025-0025-000000000025', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 'addr-0002-0002-0002-000000000002', 2, 16, 'Broadway Theatre District Suite', 'Spacious suite near Times Square, perfect for theatre lovers, 1 bedroom.', 3, 1.0, 1, 285.00, '2024-08-05 14:15:00', 'Flexible', 1),
    ('list-0026-0026-0026-000000000026', 'b2c3d4e5-f6a7-4b5c-9d0e-2f3a4b5c6d7e', 'addr-0005-0005-0005-000000000005', 2, 1, 'Hollywood Walk of Fame Loft', 'Trendy loft on Hollywood Boulevard, 1 bedroom, city views.', 2, 1.0, 1, 165.00, '2024-08-08 09:45:00', 'Moderate', 1),
    ('list-0027-0027-0027-000000000027', 'd4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', 'addr-0007-0007-0007-000000000007', 2, 1, 'San Francisco Market Street Condo', 'Downtown SF condo near BART, 2 bedrooms, tech-friendly workspace.', 4, 1.5, 2, 245.00, '2024-08-12 12:30:00', 'Moderate', 1),
    ('list-0028-0028-0028-000000000028', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 'addr-0013-0013-0013-000000000013', 1, 7, 'London Baker Street Townhouse', 'Historic townhouse on Baker Street, 3 bedrooms, classic British charm.', 6, 2.5, 3, 380.00, '2024-08-15 16:00:00', 'Strict', 1),
    ('list-0029-0029-0029-000000000029', 'f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 'addr-0033-0033-0033-000000000033', 2, 16, 'Las Vegas Strip Luxury Suite', 'High-roller suite on the Strip, 2 bedrooms, casino views.', 4, 2.0, 2, 350.00, '2024-08-18 10:45:00', 'Moderate', 1),
    ('list-0030-0030-0030-000000000030', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'addr-0014-0014-0014-000000000014', 2, 1, 'London Abbey Road Studio Flat', 'Unique studio apartment near famous Abbey Road, music themed.', 2, 1.0, 0, 115.00, '2024-08-20 13:15:00', 'Flexible', 1),
    ('list-0031-0031-0031-000000000031', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'addr-0034-0034-0034-000000000034', 2, 2, 'Manchester Deansgate Private Room', 'Private room in shared apartment, city center location.', 1, 1.0, 1, 75.00, '2024-08-22 09:00:00', 'Flexible', 1),
    ('list-0032-0032-0032-000000000032', 'd0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', 'addr-0035-0035-0035-000000000035', 1, 7, 'Edinburgh Royal Mile House', 'Traditional Scottish house on Royal Mile, 3 bedrooms, historic charm.', 6, 2.0, 3, 295.00, '2024-08-25 14:30:00', 'Moderate', 1);

-- Insert listing photos (40+ entries, multiple photos per listing)
INSERT INTO LISTINGPHOTO (photo_id, listing_id, url, caption, sort_order) VALUES 
    -- Photos for listing 1 (5th Avenue Apartment)
    ('photo-0001-0001', 'list-0001-0001-0001-000000000001', 'https://cdn.vacation-rental.com/listings/list-0001/main.jpg', 'Spacious living room with city views', 0),
    ('photo-0001-0002', 'list-0001-0001-0001-000000000001', 'https://cdn.vacation-rental.com/listings/list-0001/bedroom.jpg', 'Modern bedroom with queen bed', 1),
    ('photo-0001-0003', 'list-0001-0001-0001-000000000001', 'https://cdn.vacation-rental.com/listings/list-0001/kitchen.jpg', 'Fully equipped kitchen', 2),
    -- Photos for listing 2 (LA Sunset)
    ('photo-0002-0001', 'list-0002-0002-0002-000000000002', 'https://cdn.vacation-rental.com/listings/list-0002/main.jpg', 'Sunset view from balcony', 0),
    ('photo-0002-0002', 'list-0002-0002-0002-000000000002', 'https://cdn.vacation-rental.com/listings/list-0002/living.jpg', 'Open plan living area', 1),
    -- Photos for listing 3 (London Flat)
    ('photo-0003-0001', 'list-0003-0003-0003-000000000003', 'https://cdn.vacation-rental.com/listings/list-0003/main.jpg', 'Cozy private bedroom', 0),
    ('photo-0003-0002', 'list-0003-0003-0003-000000000003', 'https://cdn.vacation-rental.com/listings/list-0003/shared.jpg', 'Shared common area', 1),
    -- Photos for listing 4 (Miami Villa)
    ('photo-0004-0001', 'list-0004-0004-0004-000000000004', 'https://cdn.vacation-rental.com/listings/list-0004/main.jpg', 'Beachfront villa exterior', 0),
    ('photo-0004-0002', 'list-0004-0004-0004-000000000004', 'https://cdn.vacation-rental.com/listings/list-0004/pool.jpg', 'Private infinity pool', 1),
    ('photo-0004-0003', 'list-0004-0004-0004-000000000004', 'https://cdn.vacation-rental.com/listings/list-0004/beach.jpg', 'Direct beach access', 2),
    -- Photos for listing 5 (Rodeo Drive Penthouse)
    ('photo-0005-0001', 'list-0005-0005-0005-000000000005', 'https://cdn.vacation-rental.com/listings/list-0005/main.jpg', 'Panoramic LA skyline', 0),
    ('photo-0005-0002', 'list-0005-0005-0005-000000000005', 'https://cdn.vacation-rental.com/listings/list-0005/interior.jpg', 'Luxury modern interior', 1),
    -- Photos for listing 6 (Paris Champs-Élysées)
    ('photo-0006-0001', 'list-0006-0006-0006-000000000006', 'https://cdn.vacation-rental.com/listings/list-0006/main.jpg', 'Elegant Parisian living room', 0),
    ('photo-0006-0002', 'list-0006-0006-0006-000000000006', 'https://cdn.vacation-rental.com/listings/list-0006/view.jpg', 'Champs-Élysées street view', 1),
    -- Photos for listing 7 (Bondi Beach Cabin)
    ('photo-0007-0001', 'list-0007-0007-0007-000000000007', 'https://cdn.vacation-rental.com/listings/list-0007/main.jpg', 'Beach cabin exterior', 0),
    ('photo-0007-0002', 'list-0007-0007-0007-000000000007', 'https://cdn.vacation-rental.com/listings/list-0007/beach.jpg', 'Steps to Bondi Beach', 1),
    -- Photos for listing 8 (Rome Apartment)
    ('photo-0008-0001', 'list-0008-0008-0008-000000000008', 'https://cdn.vacation-rental.com/listings/list-0008/main.jpg', 'Historic Roman apartment', 0),
    ('photo-0008-0002', 'list-0008-0008-0008-000000000008', 'https://cdn.vacation-rental.com/listings/list-0008/terrace.jpg', 'Private terrace', 1),
    -- Photos for listing 9 (Alpine Chalet)
    ('photo-0009-0001', 'list-0009-0009-0009-000000000009', 'https://cdn.vacation-rental.com/listings/list-0009/main.jpg', 'Snow-covered chalet', 0),
    ('photo-0009-0002', 'list-0009-0009-0009-000000000009', 'https://cdn.vacation-rental.com/listings/list-0009/fireplace.jpg', 'Cozy fireplace lounge', 1),
    ('photo-0009-0003', 'list-0009-0009-0009-000000000009', 'https://cdn.vacation-rental.com/listings/list-0009/mountain.jpg', 'Mountain views', 2),
    -- Photos for listing 10 (Tokyo Loft)
    ('photo-0010-0001', 'list-0010-0010-0010-000000000010', 'https://cdn.vacation-rental.com/listings/list-0010/main.jpg', 'Modern Tokyo loft', 0),
    ('photo-0010-0002', 'list-0010-0010-0010-000000000010', 'https://cdn.vacation-rental.com/listings/list-0010/view.jpg', 'Shibuya crossing view', 1),
    -- Photos for listing 11-20
    ('photo-0011-0001', 'list-0011-0011-0011-000000000011', 'https://cdn.vacation-rental.com/listings/list-0011/main.jpg', 'Pike Place cottage', 0),
    ('photo-0012-0001', 'list-0012-0012-0012-000000000012', 'https://cdn.vacation-rental.com/listings/list-0012/main.jpg', 'Paris villa garden', 0),
    ('photo-0012-0002', 'list-0012-0012-0012-000000000012', 'https://cdn.vacation-rental.com/listings/list-0012/terrace.jpg', 'Outdoor terrace', 1),
    ('photo-0013-0001', 'list-0013-0013-0013-000000000013', 'https://cdn.vacation-rental.com/listings/list-0013/main.jpg', 'Amsterdam canal view', 0),
    ('photo-0014-0001', 'list-0014-0014-0014-000000000014', 'https://cdn.vacation-rental.com/listings/list-0014/main.jpg', 'Boston Back Bay condo', 0),
    ('photo-0015-0001', 'list-0015-0015-0015-000000000015', 'https://cdn.vacation-rental.com/listings/list-0015/main.jpg', 'Ginza studio interior', 0),
    ('photo-0016-0001', 'list-0016-0016-0016-000000000016', 'https://cdn.vacation-rental.com/listings/list-0016/main.jpg', 'Miami oceanfront balcony', 0),
    ('photo-0016-0002', 'list-0016-0016-0016-000000000016', 'https://cdn.vacation-rental.com/listings/list-0016/pool.jpg', 'Resort pool area', 1),
    ('photo-0017-0001', 'list-0017-0017-0017-000000000017', 'https://cdn.vacation-rental.com/listings/list-0017/main.jpg', 'Dubai penthouse living', 0),
    ('photo-0017-0002', 'list-0017-0017-0017-000000000017', 'https://cdn.vacation-rental.com/listings/list-0017/skyline.jpg', 'Dubai skyline view', 1),
    ('photo-0017-0003', 'list-0017-0017-0017-000000000017', 'https://cdn.vacation-rental.com/listings/list-0017/pool.jpg', 'Infinity pool', 2),
    ('photo-0018-0001', 'list-0018-0018-0018-000000000018', 'https://cdn.vacation-rental.com/listings/list-0018/main.jpg', 'Jumeirah beach villa', 0),
    ('photo-0019-0001', 'list-0019-0019-0019-000000000019', 'https://cdn.vacation-rental.com/listings/list-0019/main.jpg', 'Chicago lake view', 0),
    ('photo-0020-0001', 'list-0020-0020-0020-000000000020', 'https://cdn.vacation-rental.com/listings/list-0020/main.jpg', 'Sydney harbour panorama', 0),
    ('photo-0020-0002', 'list-0020-0020-0020-000000000020', 'https://cdn.vacation-rental.com/listings/list-0020/opera.jpg', 'Opera House view', 1),
    -- Photos for listing 21-32
    ('photo-0021-0001', 'list-0021-0021-0021-000000000021', 'https://cdn.vacation-rental.com/listings/list-0021/main.jpg', 'Dutch house exterior', 0),
    ('photo-0022-0001', 'list-0022-0022-0022-000000000022', 'https://cdn.vacation-rental.com/listings/list-0022/main.jpg', 'La Rambla apartment', 0),
    ('photo-0023-0001', 'list-0023-0023-0023-000000000023', 'https://cdn.vacation-rental.com/listings/list-0023/main.jpg', 'Barcelona penthouse terrace', 0),
    ('photo-0024-0001', 'list-0024-0024-0024-000000000024', 'https://cdn.vacation-rental.com/listings/list-0024/main.jpg', 'Rome classic interior', 0),
    ('photo-0025-0001', 'list-0025-0025-0025-000000000025', 'https://cdn.vacation-rental.com/listings/list-0025/main.jpg', 'Broadway suite living room', 0),
    ('photo-0026-0001', 'list-0026-0026-0026-000000000026', 'https://cdn.vacation-rental.com/listings/list-0026/main.jpg', 'Hollywood loft interior', 0),
    ('photo-0027-0001', 'list-0027-0027-0027-000000000027', 'https://cdn.vacation-rental.com/listings/list-0027/main.jpg', 'SF Market Street condo', 0),
    ('photo-0028-0001', 'list-0028-0028-0028-000000000028', 'https://cdn.vacation-rental.com/listings/list-0028/main.jpg', 'Baker Street townhouse', 0),
    ('photo-0029-0001', 'list-0029-0029-0029-000000000029', 'https://cdn.vacation-rental.com/listings/list-0029/main.jpg', 'Vegas Strip suite', 0),
    ('photo-0030-0001', 'list-0030-0030-0030-000000000030', 'https://cdn.vacation-rental.com/listings/list-0030/main.jpg', 'Abbey Road studio', 0),
    ('photo-0031-0001', 'list-0031-0031-0031-000000000031', 'https://cdn.vacation-rental.com/listings/list-0031/main.jpg', 'Manchester private room', 0),
    ('photo-0032-0001', 'list-0032-0032-0032-000000000032', 'https://cdn.vacation-rental.com/listings/list-0032/main.jpg', 'Edinburgh historic house', 0),
    ('photo-0032-0002', 'list-0032-0032-0032-000000000032', 'https://cdn.vacation-rental.com/listings/list-0032/castle.jpg', 'Castle view', 1);

-- Insert listing amenities (80+ entries showing amenity associations)
-- Note: amenity_id values reference the AMENITY table
INSERT INTO LISTINGAMENITY (listing_id, amenity_id, is_included) VALUES 
    -- Listing 1 (5th Avenue Apartment) - Urban amenities
    ('list-0001-0001-0001-000000000001', 1, 1),  -- WiFi
    ('list-0001-0001-0001-000000000001', 2, 1),  -- Air conditioning
    ('list-0001-0001-0001-000000000001', 3, 1),  -- Heating
    ('list-0001-0001-0001-000000000001', 10, 1), -- TV
    ('list-0001-0001-0001-000000000001', 11, 1), -- Workspace
    ('list-0001-0001-0001-000000000001', 25, 1), -- Elevator
    -- Listing 2 (LA Sunset) - Modern apartment
    ('list-0002-0002-0002-000000000002', 1, 1),  -- WiFi
    ('list-0002-0002-0002-000000000002', 2, 1),  -- Air conditioning
    ('list-0002-0002-0002-000000000002', 4, 1),  -- Kitchen
    ('list-0002-0002-0002-000000000002', 5, 1),  -- Washer
    ('list-0002-0002-0002-000000000002', 7, 1),  -- Free parking
    ('list-0002-0002-0002-000000000002', 18, 1), -- Balcony
    -- Listing 3 (London Flat) - Shared apartment
    ('list-0003-0003-0003-000000000003', 1, 1),  -- WiFi
    ('list-0003-0003-0003-000000000003', 3, 1),  -- Heating
    ('list-0003-0003-0003-000000000003', 10, 1), -- TV
    -- Listing 4 (Miami Villa) - Luxury beachfront
    ('list-0004-0004-0004-000000000004', 1, 1),  -- WiFi
    ('list-0004-0004-0004-000000000004', 2, 1),  -- Air conditioning
    ('list-0004-0004-0004-000000000004', 4, 1),  -- Kitchen
    ('list-0004-0004-0004-000000000004', 8, 1),  -- Pool
    ('list-0004-0004-0004-000000000004', 9, 1),  -- Hot tub
    ('list-0004-0004-0004-000000000004', 16, 1), -- BBQ grill
    ('list-0004-0004-0004-000000000004', 20, 1), -- Beach access
    ('list-0004-0004-0004-000000000004', 51, 1), -- Ocean view
    -- Listing 5 (Rodeo Drive Penthouse) - Ultra luxury
    ('list-0005-0005-0005-000000000005', 1, 1),  -- WiFi
    ('list-0005-0005-0005-000000000005', 2, 1),  -- Air conditioning
    ('list-0005-0005-0005-000000000005', 4, 1),  -- Kitchen
    ('list-0005-0005-0005-000000000005', 15, 1), -- Gym
    ('list-0005-0005-0005-000000000005', 24, 1), -- Garage
    ('list-0005-0005-0005-000000000005', 26, 1), -- Doorman
    ('list-0005-0005-0005-000000000005', 27, 1), -- Smart TV
    ('list-0005-0005-0005-000000000005', 52, 1), -- City view
    -- Listing 6 (Paris Champs-Élysées)
    ('list-0006-0006-0006-000000000006', 1, 1),  -- WiFi
    ('list-0006-0006-0006-000000000006', 3, 1),  -- Heating
    ('list-0006-0006-0006-000000000006', 4, 1),  -- Kitchen
    ('list-0006-0006-0006-000000000006', 25, 1), -- Elevator
    ('list-0006-0006-0006-000000000006', 33, 1), -- Dishwasher
    -- Listing 7 (Bondi Beach Cabin)
    ('list-0007-0007-0007-000000000007', 1, 1),  -- WiFi
    ('list-0007-0007-0007-000000000007', 2, 1),  -- Air conditioning
    ('list-0007-0007-0007-000000000007', 7, 1),  -- Free parking
    ('list-0007-0007-0007-000000000007', 20, 1), -- Beach access
    ('list-0007-0007-0007-000000000007', 48, 1), -- Hammock
    -- Listing 8 (Rome Apartment)
    ('list-0008-0008-0008-000000000008', 1, 1),  -- WiFi
    ('list-0008-0008-0008-000000000008', 2, 1),  -- Air conditioning
    ('list-0008-0008-0008-000000000008', 4, 1),  -- Kitchen
    ('list-0008-0008-0008-000000000008', 19, 1), -- Patio
    -- Listing 9 (Alpine Chalet)
    ('list-0009-0009-0009-000000000009', 1, 1),  -- WiFi
    ('list-0009-0009-0009-000000000009', 3, 1),  -- Heating
    ('list-0009-0009-0009-000000000009', 4, 1),  -- Kitchen
    ('list-0009-0009-0009-000000000009', 22, 1), -- Ski-in/Ski-out
    ('list-0009-0009-0009-000000000009', 31, 1), -- Fireplace
    ('list-0009-0009-0009-000000000009', 46, 1), -- Sauna
    ('list-0009-0009-0009-000000000009', 50, 1), -- Mountain view
    -- Listing 10 (Tokyo Loft)
    ('list-0010-0010-0010-000000000010', 1, 1),  -- WiFi
    ('list-0010-0010-0010-000000000010', 2, 1),  -- Air conditioning
    ('list-0010-0010-0010-000000000010', 11, 1), -- Workspace
    ('list-0010-0010-0010-000000000010', 27, 1), -- Smart TV
    ('list-0010-0010-0010-000000000010', 52, 1), -- City view
    -- Listing 11-15
    ('list-0011-0011-0011-000000000011', 1, 1),  -- WiFi
    ('list-0011-0011-0011-000000000011', 3, 1),  -- Heating
    ('list-0011-0011-0011-000000000011', 4, 1),  -- Kitchen
    ('list-0012-0012-0012-000000000012', 1, 1),  -- WiFi
    ('list-0012-0012-0012-000000000012', 4, 1),  -- Kitchen
    ('list-0012-0012-0012-000000000012', 8, 1),  -- Pool
    ('list-0012-0012-0012-000000000012', 17, 1), -- Garden
    ('list-0012-0012-0012-000000000012', 24, 1), -- Garage
    ('list-0013-0013-0013-000000000013', 1, 1),  -- WiFi
    ('list-0013-0013-0013-000000000013', 3, 1),  -- Heating
    ('list-0013-0013-0013-000000000013', 4, 1),  -- Kitchen
    ('list-0014-0014-0014-000000000014', 1, 1),  -- WiFi
    ('list-0014-0014-0014-000000000014', 2, 1),  -- Air conditioning
    ('list-0014-0014-0014-000000000014', 4, 1),  -- Kitchen
    ('list-0014-0014-0014-000000000014', 15, 1), -- Gym
    ('list-0015-0015-0015-000000000015', 1, 1),  -- WiFi
    ('list-0015-0015-0015-000000000015', 2, 1),  -- Air conditioning
    ('list-0015-0015-0015-000000000015', 11, 1), -- Workspace
    -- Listing 16-20
    ('list-0016-0016-0016-000000000016', 1, 1),  -- WiFi
    ('list-0016-0016-0016-000000000016', 2, 1),  -- Air conditioning
    ('list-0016-0016-0016-000000000016', 8, 1),  -- Pool
    ('list-0016-0016-0016-000000000016', 15, 1), -- Gym
    ('list-0016-0016-0016-000000000016', 20, 1), -- Beach access
    ('list-0017-0017-0017-000000000017', 1, 1),  -- WiFi
    ('list-0017-0017-0017-000000000017', 2, 1),  -- Air conditioning
    ('list-0017-0017-0017-000000000017', 8, 1),  -- Pool
    ('list-0017-0017-0017-000000000017', 15, 1), -- Gym
    ('list-0017-0017-0017-000000000017', 26, 1), -- Doorman
    ('list-0017-0017-0017-000000000017', 46, 1), -- Sauna
    ('list-0018-0018-0018-000000000018', 1, 1),  -- WiFi
    ('list-0018-0018-0018-000000000018', 2, 1),  -- Air conditioning
    ('list-0018-0018-0018-000000000018', 8, 1),  -- Pool
    ('list-0018-0018-0018-000000000018', 20, 1), -- Beach access
    ('list-0019-0019-0019-000000000019', 1, 1),  -- WiFi
    ('list-0019-0019-0019-000000000019', 2, 1),  -- Air conditioning
    ('list-0019-0019-0019-000000000019', 4, 1),  -- Kitchen
    ('list-0019-0019-0019-000000000019', 52, 1), -- City view
    ('list-0020-0020-0020-000000000020', 1, 1),  -- WiFi
    ('list-0020-0020-0020-000000000020', 2, 1),  -- Air conditioning
    ('list-0020-0020-0020-000000000020', 4, 1),  -- Kitchen
    ('list-0020-0020-0020-000000000020', 51, 1), -- Ocean view
    -- Listing 21-25
    ('list-0021-0021-0021-000000000021', 1, 1),  -- WiFi
    ('list-0021-0021-0021-000000000021', 3, 1),  -- Heating
    ('list-0021-0021-0021-000000000021', 4, 1),  -- Kitchen
    ('list-0021-0021-0021-000000000021', 17, 1), -- Garden
    ('list-0022-0022-0022-000000000022', 1, 1),  -- WiFi
    ('list-0022-0022-0022-000000000022', 2, 1),  -- Air conditioning
    ('list-0022-0022-0022-000000000022', 4, 1),  -- Kitchen
    ('list-0022-0022-0022-000000000022', 18, 1), -- Balcony
    ('list-0023-0023-0023-000000000023', 1, 1),  -- WiFi
    ('list-0023-0023-0023-000000000023', 2, 1),  -- Air conditioning
    ('list-0023-0023-0023-000000000023', 4, 1),  -- Kitchen
    ('list-0023-0023-0023-000000000023', 18, 1), -- Balcony
    ('list-0023-0023-0023-000000000023', 52, 1), -- City view
    ('list-0024-0024-0024-000000000024', 1, 1),  -- WiFi
    ('list-0024-0024-0024-000000000024', 2, 1),  -- Air conditioning
    ('list-0024-0024-0024-000000000024', 4, 1),  -- Kitchen
    ('list-0025-0025-0025-000000000025', 1, 1),  -- WiFi
    ('list-0025-0025-0025-000000000025', 2, 1),  -- Air conditioning
    ('list-0025-0025-0025-000000000025', 10, 1), -- TV
    ('list-0025-0025-0025-000000000025', 11, 1), -- Workspace
    -- Listing 26-32
    ('list-0026-0026-0026-000000000026', 1, 1),  -- WiFi
    ('list-0026-0026-0026-000000000026', 2, 1),  -- Air conditioning
    ('list-0026-0026-0026-000000000026', 11, 1), -- Workspace
    ('list-0027-0027-0027-000000000027', 1, 1),  -- WiFi
    ('list-0027-0027-0027-000000000027', 3, 1),  -- Heating
    ('list-0027-0027-0027-000000000027', 4, 1),  -- Kitchen
    ('list-0027-0027-0027-000000000027', 11, 1), -- Workspace
    ('list-0028-0028-0028-000000000028', 1, 1),  -- WiFi
    ('list-0028-0028-0028-000000000028', 3, 1),  -- Heating
    ('list-0028-0028-0028-000000000028', 4, 1),  -- Kitchen
    ('list-0028-0028-0028-000000000028', 31, 1), -- Fireplace
    ('list-0029-0029-0029-000000000029', 1, 1),  -- WiFi
    ('list-0029-0029-0029-000000000029', 2, 1),  -- Air conditioning
    ('list-0029-0029-0029-000000000029', 15, 1), -- Gym
    ('list-0029-0029-0029-000000000029', 27, 1), -- Smart TV
    ('list-0030-0030-0030-000000000030', 1, 1),  -- WiFi
    ('list-0030-0030-0030-000000000030', 3, 1),  -- Heating
    ('list-0030-0030-0030-000000000030', 10, 1), -- TV
    ('list-0031-0031-0031-000000000031', 1, 1),  -- WiFi
    ('list-0031-0031-0031-000000000031', 3, 1),  -- Heating
    ('list-0032-0032-0032-000000000032', 1, 1),  -- WiFi
    ('list-0032-0032-0032-000000000032', 3, 1),  -- Heating
    ('list-0032-0032-0032-000000000032', 4, 1),  -- Kitchen
    ('list-0032-0032-0032-000000000032', 31, 1); -- Fireplace

-- Insert pricing rules (60+ entries showing seasonal multi-currency pricing)
-- Note: This is a ternary relationship (listing_id, season_id, currency_code)
INSERT INTO PRICINGRULE (listing_id, season_id, currency_code, price, min_nights, max_nights) VALUES 
    -- Listing 1 pricing (NYC apartment) - USD and EUR
    ('list-0001-0001-0001-000000000001', 1, 'USD', 200.00, 2, 30),  -- Low Season USD
    ('list-0001-0001-0001-000000000001', 2, 'USD', 250.00, 2, 30),  -- Mid Season USD
    ('list-0001-0001-0001-000000000001', 3, 'USD', 300.00, 3, 14),  -- High Season USD
    ('list-0001-0001-0001-000000000001', 4, 'USD', 400.00, 5, 10),  -- Peak Season USD
    ('list-0001-0001-0001-000000000001', 1, 'EUR', 185.00, 2, 30),  -- Low Season EUR
    ('list-0001-0001-0001-000000000001', 3, 'EUR', 275.00, 3, 14),  -- High Season EUR
    -- Listing 4 pricing (Miami Villa) - USD
    ('list-0004-0004-0004-000000000004', 1, 'USD', 450.00, 3, 30),  -- Low Season
    ('list-0004-0004-0004-000000000004', 2, 'USD', 550.00, 3, 21),  -- Mid Season
    ('list-0004-0004-0004-000000000004', 3, 'USD', 700.00, 5, 14),  -- High Season
    ('list-0004-0004-0004-000000000004', 4, 'USD', 950.00, 7, 10),  -- Peak Season
    -- Listing 5 pricing (Rodeo Drive Penthouse) - USD
    ('list-0005-0005-0005-000000000005', 1, 'USD', 650.00, 3, 30),
    ('list-0005-0005-0005-000000000005', 2, 'USD', 750.00, 3, 21),
    ('list-0005-0005-0005-000000000005', 3, 'USD', 900.00, 5, 14),
    ('list-0005-0005-0005-000000000005', 4, 'USD', 1200.00, 7, 10),
    -- Listing 6 pricing (Paris) - EUR and USD
    ('list-0006-0006-0006-000000000006', 1, 'EUR', 250.00, 2, 30),
    ('list-0006-0006-0006-000000000006', 2, 'EUR', 320.00, 2, 21),
    ('list-0006-0006-0006-000000000006', 3, 'EUR', 420.00, 3, 14),
    ('list-0006-0006-0006-000000000006', 1, 'USD', 270.00, 2, 30),
    ('list-0006-0006-0006-000000000006', 3, 'USD', 460.00, 3, 14),
    -- Listing 9 pricing (Alpine Chalet) - EUR and CHF
    ('list-0009-0009-0009-000000000009', 18, 'EUR', 350.00, 5, 14), -- Winter Sports
    ('list-0009-0009-0009-000000000009', 23, 'EUR', 400.00, 7, 10), -- Ski Season
    ('list-0009-0009-0009-000000000009', 18, 'CHF', 380.00, 5, 14),
    ('list-0009-0009-0009-000000000009', 23, 'CHF', 430.00, 7, 10),
    -- Listing 10 pricing (Tokyo) - JPY and USD
    ('list-0010-0010-0010-000000000010', 1, 'JPY', 28000.00, 1, 30),
    ('list-0010-0010-0010-000000000010', 2, 'JPY', 35000.00, 2, 21),
    ('list-0010-0010-0010-000000000010', 3, 'JPY', 42000.00, 3, 14),
    ('list-0010-0010-0010-000000000010', 1, 'USD', 190.00, 1, 30),
    ('list-0010-0010-0010-000000000010', 3, 'USD', 285.00, 3, 14),
    -- Listing 12 pricing (Paris Villa) - EUR
    ('list-0012-0012-0012-000000000012', 1, 'EUR', 750.00, 5, 30),
    ('list-0012-0012-0012-000000000012', 2, 'EUR', 890.00, 5, 21),
    ('list-0012-0012-0012-000000000012', 3, 'EUR', 1100.00, 7, 14),
    ('list-0012-0012-0012-000000000012', 4, 'EUR', 1400.00, 7, 10),
    -- Listing 13 pricing (Amsterdam) - EUR
    ('list-0013-0013-0013-000000000013', 1, 'EUR', 125.00, 2, 30),
    ('list-0013-0013-0013-000000000013', 2, 'EUR', 155.00, 2, 21),
    ('list-0013-0013-0013-000000000013', 3, 'EUR', 195.00, 3, 14),
    -- Listing 16 pricing (Miami Beach Condo) - USD
    ('list-0016-0016-0016-000000000016', 1, 'USD', 350.00, 3, 30),
    ('list-0016-0016-0016-000000000016', 2, 'USD', 425.00, 3, 21),
    ('list-0016-0016-0016-000000000016', 3, 'USD', 550.00, 5, 14),
    ('list-0016-0016-0016-000000000016', 4, 'USD', 700.00, 7, 10),
    -- Listing 17 pricing (Dubai Penthouse) - AED and USD
    ('list-0017-0017-0017-000000000017', 1, 'AED', 4000.00, 5, 30),
    ('list-0017-0017-0017-000000000017', 2, 'AED', 4800.00, 5, 21),
    ('list-0017-0017-0017-000000000017', 3, 'AED', 5500.00, 7, 14),
    ('list-0017-0017-0017-000000000017', 1, 'USD', 1090.00, 5, 30),
    ('list-0017-0017-0017-000000000017', 3, 'USD', 1500.00, 7, 14),
    -- Listing 18 pricing (Jumeirah Villa) - AED
    ('list-0018-0018-0018-000000000018', 1, 'AED', 2300.00, 3, 30),
    ('list-0018-0018-0018-000000000018', 2, 'AED', 2800.00, 3, 21),
    ('list-0018-0018-0018-000000000018', 3, 'AED', 3200.00, 5, 14),
    -- Listing 20 pricing (Sydney) - AUD and USD
    ('list-0020-0020-0020-000000000020', 1, 'AUD', 300.00, 2, 30),
    ('list-0020-0020-0020-000000000020', 2, 'AUD', 380.00, 2, 21),
    ('list-0020-0020-0020-000000000020', 3, 'AUD', 450.00, 3, 14),
    ('list-0020-0020-0020-000000000020', 1, 'USD', 195.00, 2, 30),
    ('list-0020-0020-0020-000000000020', 3, 'USD', 290.00, 3, 14),
    -- Listing 22 pricing (Barcelona) - EUR
    ('list-0022-0022-0022-000000000022', 1, 'EUR', 140.00, 2, 30),
    ('list-0022-0022-0022-000000000022', 2, 'EUR', 175.00, 2, 21),
    ('list-0022-0022-0022-000000000022', 3, 'EUR', 220.00, 3, 14),
    ('list-0022-0022-0022-000000000022', 20, 'EUR', 280.00, 5, 10), -- Festival Season
    -- Listing 23 pricing (Barcelona Penthouse) - EUR
    ('list-0023-0023-0023-000000000023', 1, 'EUR', 400.00, 3, 30),
    ('list-0023-0023-0023-000000000023', 2, 'EUR', 495.00, 3, 21),
    ('list-0023-0023-0023-000000000023', 3, 'EUR', 620.00, 5, 14),
    ('list-0023-0023-0023-000000000023', 4, 'EUR', 800.00, 7, 10);

-- Insert calendar availability (80+ entries for various listings)
INSERT INTO CALENDARAVAILABILITY (listing_id, date, is_available, override_price) VALUES 
    -- Listing 1 availability (Jan-Mar 2025)
    ('list-0001-0001-0001-000000000001', '2025-01-15', 1, NULL),
    ('list-0001-0001-0001-000000000001', '2025-01-16', 1, NULL),
    ('list-0001-0001-0001-000000000001', '2025-01-17', 1, NULL),
    ('list-0001-0001-0001-000000000001', '2025-02-14', 1, 350.00), -- Valentine's Day premium
    ('list-0001-0001-0001-000000000001', '2025-02-15', 1, 350.00),
    ('list-0001-0001-0001-000000000001', '2025-03-10', 1, NULL),
    ('list-0001-0001-0001-000000000001', '2025-03-20', 0, NULL),   -- Booked/unavailable
    ('list-0001-0001-0001-000000000001', '2025-03-21', 0, NULL),
    -- Listing 4 availability (Miami Villa)
    ('list-0004-0004-0004-000000000004', '2025-06-01', 1, NULL),
    ('list-0004-0004-0004-000000000004', '2025-06-15', 1, NULL),
    ('list-0004-0004-0004-000000000004', '2025-07-04', 1, 1100.00), -- July 4th premium
    ('list-0004-0004-0004-000000000004', '2025-07-05', 1, 1100.00),
    ('list-0004-0004-0004-000000000004', '2025-08-10', 0, NULL),
    ('list-0004-0004-0004-000000000004', '2025-08-11', 0, NULL),
    ('list-0004-0004-0004-000000000004', '2025-12-24', 1, 1200.00), -- Christmas premium
    ('list-0004-0004-0004-000000000004', '2025-12-25', 1, 1200.00),
    ('list-0004-0004-0004-000000000004', '2025-12-31', 1, 1500.00), -- New Year's Eve
    -- Listing 6 availability (Paris)
    ('list-0006-0006-0006-000000000006', '2025-04-10', 1, NULL),
    ('list-0006-0006-0006-000000000006', '2025-04-20', 1, NULL),
    ('list-0006-0006-0006-000000000006', '2025-05-01', 1, 450.00), -- May Day premium
    ('list-0006-0006-0006-000000000006', '2025-06-15', 1, NULL),
    ('list-0006-0006-0006-000000000006', '2025-07-14', 1, 550.00), -- Bastille Day premium
    ('list-0006-0006-0006-000000000006', '2025-08-05', 0, NULL),
    ('list-0006-0006-0006-000000000006', '2025-08-06', 0, NULL),
    -- Listing 9 availability (Alpine Chalet)
    ('list-0009-0009-0009-000000000009', '2025-01-15', 1, NULL),
    ('list-0009-0009-0009-000000000009', '2025-02-10', 1, NULL),
    ('list-0009-0009-0009-000000000009', '2025-02-15', 0, NULL),   -- Booked
    ('list-0009-0009-0009-000000000009', '2025-12-20', 1, 500.00), -- Holiday ski premium
    ('list-0009-0009-0009-000000000009', '2025-12-25', 1, 600.00),
    ('list-0009-0009-0009-000000000009', '2025-12-31', 1, 700.00),
    -- Listing 10 availability (Tokyo)
    ('list-0010-0010-0010-000000000010', '2025-03-25', 1, NULL),
    ('list-0010-0010-0010-000000000010', '2025-04-01', 1, 280.00), -- Cherry blossom season
    ('list-0010-0010-0010-000000000010', '2025-04-05', 1, 280.00),
    ('list-0010-0010-0010-000000000010', '2025-05-15', 1, NULL),
    ('list-0010-0010-0010-000000000010', '2025-06-20', 0, NULL),
    ('list-0010-0010-0010-000000000010', '2025-07-10', 1, NULL),
    -- Listing 12 availability (Paris Villa)
    ('list-0012-0012-0012-000000000012', '2025-05-10', 1, NULL),
    ('list-0012-0012-0012-000000000012', '2025-06-01', 1, NULL),
    ('list-0012-0012-0012-000000000012', '2025-07-20', 0, NULL),
    ('list-0012-0012-0012-000000000012', '2025-08-15', 1, NULL),
    ('list-0012-0012-0012-000000000012', '2025-12-28', 1, 1800.00), -- New Year week premium
    -- Listing 17 availability (Dubai Penthouse)
    ('list-0017-0017-0017-000000000017', '2025-01-05', 1, NULL),
    ('list-0017-0017-0017-000000000017', '2025-02-10', 1, NULL),
    ('list-0017-0017-0017-000000000017', '2025-03-15', 0, NULL),
    ('list-0017-0017-0017-000000000017', '2025-11-10', 1, NULL),
    ('list-0017-0017-0017-000000000017', '2025-12-15', 1, NULL),
    ('list-0017-0017-0017-000000000017', '2025-12-31', 1, 2000.00), -- NYE premium
    -- Listing 20 availability (Sydney)
    ('list-0020-0020-0020-000000000020', '2025-01-01', 1, 500.00), -- New Year's Day
    ('list-0020-0020-0020-000000000020', '2025-01-26', 1, 450.00), -- Australia Day
    ('list-0020-0020-0020-000000000020', '2025-03-15', 1, NULL),
    ('list-0020-0020-0020-000000000020', '2025-06-10', 1, NULL),
    ('list-0020-0020-0020-000000000020', '2025-07-20', 0, NULL),
    ('list-0020-0020-0020-000000000020', '2025-12-25', 1, 550.00), -- Christmas
    -- Listing 22 availability (Barcelona)
    ('list-0022-0022-0022-000000000022', '2025-04-15', 1, NULL),
    ('list-0022-0022-0022-000000000022', '2025-05-20', 1, NULL),
    ('list-0022-0022-0022-000000000022', '2025-06-24', 1, 250.00), -- Sant Joan festival
    ('list-0022-0022-0022-000000000022', '2025-08-15', 0, NULL),
    ('list-0022-0022-0022-000000000022', '2025-09-24', 1, 300.00), -- La Mercè festival
    -- Listing 23 availability (Barcelona Penthouse)
    ('list-0023-0023-0023-000000000023', '2025-02-10', 1, NULL),
    ('list-0023-0023-0023-000000000023', '2025-03-20', 1, NULL),
    ('list-0023-0023-0023-000000000023', '2025-06-10', 1, NULL),
    ('list-0023-0023-0023-000000000023', '2025-07-15', 0, NULL),
    ('list-0023-0023-0023-000000000023', '2025-08-20', 1, NULL),
    ('list-0023-0023-0023-000000000023', '2025-12-31', 1, 1200.00), -- NYE premium
    -- Additional listings availability
    ('list-0005-0005-0005-000000000005', '2025-02-14', 1, 1000.00), -- Valentine's premium
    ('list-0005-0005-0005-000000000005', '2025-07-04', 1, 1500.00), -- July 4th
    ('list-0007-0007-0007-000000000007', '2025-01-15', 1, NULL),
    ('list-0007-0007-0007-000000000007', '2025-06-20', 1, NULL),
    ('list-0007-0007-0007-000000000007', '2025-12-25', 1, 250.00),
    ('list-0011-0011-0011-000000000011', '2025-03-10', 1, NULL),
    ('list-0011-0011-0011-000000000011', '2025-05-15', 1, NULL),
    ('list-0013-0013-0013-000000000013', '2025-04-27', 1, 220.00), -- King's Day
    ('list-0013-0013-0013-000000000013', '2025-08-10', 0, NULL),
    ('list-0016-0016-0016-000000000016', '2025-03-15', 1, NULL),
    ('list-0016-0016-0016-000000000016', '2025-07-04', 1, 900.00),
    ('list-0018-0018-0018-000000000018', '2025-11-15', 1, NULL),
    ('list-0018-0018-0018-000000000018', '2025-12-31', 1, 1000.00);

-- Insert bookings (35+ entries with various statuses and dates)
INSERT INTO BOOKING (booking_id, guest_user_id, listing_id, currency_code, check_in, check_out, guests, total_amount, status, booked_at) VALUES 
    ('book-0001-0001-0001-000000000001', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'list-0001-0001-0001-000000000001', 'USD', '2025-03-20', '2025-03-23', 2, 750.00, 'completed', '2024-12-15 10:30:00'),
    ('book-0002-0002-0002-000000000002', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'list-0004-0004-0004-000000000004', 'USD', '2025-08-10', '2025-08-15', 6, 3500.00, 'confirmed', '2025-06-20 14:15:00'),
    ('book-0003-0003-0003-000000000003', 'a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 'list-0006-0006-0006-000000000006', 'EUR', '2025-08-05', '2025-08-10', 3, 1600.00, 'cancelled', '2025-05-10 09:20:00'),
    ('book-0004-0004-0004-000000000004', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 'list-0010-0010-0010-000000000010', 'JPY', '2025-06-20', '2025-06-25', 2, 175000.00, 'completed', '2025-04-15 11:45:00'),
    ('book-0005-0005-0005-000000000005', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'list-0009-0009-0009-000000000009', 'EUR', '2025-02-15', '2025-02-22', 4, 2450.00, 'completed', '2024-11-20 16:00:00'),
    ('book-0006-0006-0006-000000000006', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 'list-0012-0012-0012-000000000012', 'EUR', '2025-07-20', '2025-07-27', 8, 6200.00, 'confirmed', '2025-05-25 10:15:00'),
    ('book-0007-0007-0007-000000000007', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'list-0017-0017-0017-000000000017', 'USD', '2025-03-15', '2025-03-20', 6, 7500.00, 'completed', '2025-01-10 13:30:00'),
    ('book-0008-0008-0008-000000000008', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'list-0020-0020-0020-000000000020', 'AUD', '2025-07-20', '2025-07-25', 3, 1900.00, 'confirmed', '2025-06-10 09:00:00'),
    ('book-0009-0009-0009-000000000009', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'list-0022-0022-0022-000000000022', 'EUR', '2025-08-15', '2025-08-20', 2, 875.00, 'confirmed', '2025-07-01 15:20:00'),
    ('book-0010-0010-0010-000000000010', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'list-0007-0007-0007-000000000007', 'AUD', '2025-01-15', '2025-01-20', 2, 825.00, 'completed', '2024-11-05 12:45:00'),
    ('book-0011-0011-0011-000000000011', 'e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', 'list-0013-0013-0013-000000000013', 'EUR', '2025-08-10', '2025-08-14', 2, 620.00, 'confirmed', '2025-07-15 11:00:00'),
    ('book-0012-0012-0012-000000000012', 'a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 'list-0005-0005-0005-000000000005', 'USD', '2025-02-14', '2025-02-17', 4, 3000.00, 'completed', '2024-12-20 10:30:00'),
    ('book-0013-0013-0013-000000000013', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'list-0008-0008-0008-000000000008', 'EUR', '2025-05-10', '2025-05-15', 3, 725.00, 'completed', '2025-03-15 14:20:00'),
    ('book-0014-0014-0014-000000000014', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'list-0016-0016-0016-000000000016', 'USD', '2025-03-15', '2025-03-20', 4, 2125.00, 'completed', '2025-01-20 16:45:00'),
    ('book-0015-0015-0015-000000000015', 'd8e9f0a1-b2c3-4d5e-5f6a-8b9c0d1e2f3a', 'list-0018-0018-0018-000000000018', 'AED', '2025-11-15', '2025-11-20', 5, 14000.00, 'confirmed', '2025-09-10 09:30:00'),
    ('book-0016-0016-0016-000000000016', 'e9f0a1b2-c3d4-4e5f-6a7b-9c0d1e2f3a4b', 'list-0023-0023-0023-000000000023', 'EUR', '2025-07-15', '2025-07-20', 4, 2475.00, 'confirmed', '2025-06-05 13:15:00'),
    ('book-0017-0017-0017-000000000017', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'list-0011-0011-0011-000000000011', 'USD', '2025-03-10', '2025-03-13', 2, 375.00, 'completed', '2025-02-01 11:20:00'),
    ('book-0018-0018-0018-000000000018', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'list-0014-0014-0014-000000000014', 'USD', '2025-06-10', '2025-06-14', 3, 780.00, 'completed', '2025-04-20 10:00:00'),
    ('book-0019-0019-0019-000000000019', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'list-0015-0015-0015-000000000015', 'JPY', '2025-04-01', '2025-04-05', 2, 56000.00, 'completed', '2025-02-15 14:30:00'),
    ('book-0020-0020-0020-000000000020', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'list-0019-0019-0019-000000000019', 'USD', '2025-05-15', '2025-05-19', 4, 880.00, 'completed', '2025-03-25 09:45:00'),
    ('book-0021-0021-0021-000000000021', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 'list-0021-0021-0021-000000000021', 'EUR', '2025-08-01', '2025-08-07', 6, 2040.00, 'confirmed', '2025-06-20 15:00:00'),
    ('book-0022-0022-0022-000000000022', 'e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', 'list-0024-0024-0024-000000000024', 'EUR', '2025-09-10', '2025-09-15', 3, 950.00, 'pending', '2025-08-15 10:30:00'),
    ('book-0023-0023-0023-000000000023', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'list-0025-0025-0025-000000000025', 'USD', '2025-10-05', '2025-10-08', 2, 855.00, 'pending', '2025-09-01 11:15:00'),
    ('book-0024-0024-0024-000000000024', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'list-0026-0026-0026-000000000026', 'USD', '2025-11-01', '2025-11-05', 2, 660.00, 'pending', '2025-09-20 14:00:00'),
    ('book-0025-0025-0025-000000000025', 'a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 'list-0027-0027-0027-000000000027', 'USD', '2025-12-01', '2025-12-05', 3, 980.00, 'pending', '2025-10-10 09:30:00'),
    ('book-0026-0026-0026-000000000026', 'd8e9f0a1-b2c3-4d5e-5f6a-8b9c0d1e2f3a', 'list-0028-0028-0028-000000000028', 'GBP', '2025-07-10', '2025-07-15', 5, 1900.00, 'confirmed', '2025-05-20 16:30:00'),
    ('book-0027-0027-0027-000000000027', 'e9f0a1b2-c3d4-4e5f-6a7b-9c0d1e2f3a4b', 'list-0029-0029-0029-000000000029', 'USD', '2025-08-20', '2025-08-24', 3, 1400.00, 'confirmed', '2025-07-05 12:00:00'),
    ('book-0028-0028-0028-000000000028', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'list-0030-0030-0030-000000000030', 'GBP', '2025-06-15', '2025-06-18', 2, 345.00, 'completed', '2025-04-30 10:45:00'),
    ('book-0029-0029-0029-000000000029', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'list-0031-0031-0031-000000000031', 'GBP', '2025-05-20', '2025-05-23', 1, 225.00, 'completed', '2025-04-10 15:20:00'),
    ('book-0030-0030-0030-000000000030', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'list-0032-0032-0032-000000000032', 'GBP', '2025-09-15', '2025-09-19', 4, 1180.00, 'pending', '2025-08-20 11:00:00'),
    ('book-0031-0031-0031-000000000031', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'list-0003-0003-0003-000000000003', 'GBP', '2025-04-15', '2025-04-18', 1, 285.00, 'completed', '2025-03-01 09:15:00'),
    ('book-0032-0032-0032-000000000032', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'list-0002-0002-0002-000000000002', 'USD', '2025-07-10', '2025-07-15', 3, 900.00, 'confirmed', '2025-06-01 14:45:00'),
    ('book-0033-0033-0033-000000000033', 'e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', 'list-0004-0004-0004-000000000004', 'USD', '2025-12-24', '2025-12-28', 7, 4800.00, 'pending', '2025-10-15 10:00:00'),
    ('book-0034-0034-0034-000000000034', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 'list-0009-0009-0009-000000000009', 'CHF', '2025-12-20', '2025-12-27', 5, 3010.00, 'pending', '2025-10-01 13:20:00'),
    ('book-0035-0035-0035-000000000035', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'list-0017-0017-0017-000000000017', 'AED', '2025-12-31', '2026-01-05', 8, 30000.00, 'pending', '2025-11-01 16:00:00');

-- Insert payments (35+ entries matching bookings)
INSERT INTO PAYMENT (payment_id, booking_id, currency_code, provider, amount, status, paid_at) VALUES 
    ('pay-0001-0001-0001-000000000001', 'book-0001-0001-0001-000000000001', 'USD', 'Stripe', 750.00, 'completed', '2024-12-15 10:35:00'),
    ('pay-0002-0002-0002-000000000002', 'book-0002-0002-0002-000000000002', 'USD', 'PayPal', 3500.00, 'completed', '2025-06-20 14:20:00'),
    ('pay-0003-0003-0003-000000000003', 'book-0003-0003-0003-000000000003', 'EUR', 'Stripe', 1600.00, 'refunded', '2025-05-10 09:25:00'),
    ('pay-0004-0004-0004-000000000004', 'book-0004-0004-0004-000000000004', 'JPY', 'Stripe', 175000.00, 'completed', '2025-04-15 11:50:00'),
    ('pay-0005-0005-0005-000000000005', 'book-0005-0005-0005-000000000005', 'EUR', 'PayPal', 2450.00, 'completed', '2024-11-20 16:05:00'),
    ('pay-0006-0006-0006-000000000006', 'book-0006-0006-0006-000000000006', 'EUR', 'Stripe', 6200.00, 'completed', '2025-05-25 10:20:00'),
    ('pay-0007-0007-0007-000000000007', 'book-0007-0007-0007-000000000007', 'USD', 'Stripe', 7500.00, 'completed', '2025-01-10 13:35:00'),
    ('pay-0008-0008-0008-000000000008', 'book-0008-0008-0008-000000000008', 'AUD', 'PayPal', 1900.00, 'completed', '2025-06-10 09:05:00'),
    ('pay-0009-0009-0009-000000000009', 'book-0009-0009-0009-000000000009', 'EUR', 'Stripe', 875.00, 'completed', '2025-07-01 15:25:00'),
    ('pay-0010-0010-0010-000000000010', 'book-0010-0010-0010-000000000010', 'AUD', 'Stripe', 825.00, 'completed', '2024-11-05 12:50:00'),
    ('pay-0011-0011-0011-000000000011', 'book-0011-0011-0011-000000000011', 'EUR', 'PayPal', 620.00, 'completed', '2025-07-15 11:05:00'),
    ('pay-0012-0012-0012-000000000012', 'book-0012-0012-0012-000000000012', 'USD', 'Stripe', 3000.00, 'completed', '2024-12-20 10:35:00'),
    ('pay-0013-0013-0013-000000000013', 'book-0013-0013-0013-000000000013', 'EUR', 'Stripe', 725.00, 'completed', '2025-03-15 14:25:00'),
    ('pay-0014-0014-0014-000000000014', 'book-0014-0014-0014-000000000014', 'USD', 'PayPal', 2125.00, 'completed', '2025-01-20 16:50:00'),
    ('pay-0015-0015-0015-000000000015', 'book-0015-0015-0015-000000000015', 'AED', 'Stripe', 14000.00, 'completed', '2025-09-10 09:35:00'),
    ('pay-0016-0016-0016-000000000016', 'book-0016-0016-0016-000000000016', 'EUR', 'Stripe', 2475.00, 'completed', '2025-06-05 13:20:00'),
    ('pay-0017-0017-0017-000000000017', 'book-0017-0017-0017-000000000017', 'USD', 'PayPal', 375.00, 'completed', '2025-02-01 11:25:00'),
    ('pay-0018-0018-0018-000000000018', 'book-0018-0018-0018-000000000018', 'USD', 'Stripe', 780.00, 'completed', '2025-04-20 10:05:00'),
    ('pay-0019-0019-0019-000000000019', 'book-0019-0019-0019-000000000019', 'JPY', 'Stripe', 56000.00, 'completed', '2025-02-15 14:35:00'),
    ('pay-0020-0020-0020-000000000020', 'book-0020-0020-0020-000000000020', 'USD', 'PayPal', 880.00, 'completed', '2025-03-25 09:50:00'),
    ('pay-0021-0021-0021-000000000021', 'book-0021-0021-0021-000000000021', 'EUR', 'Stripe', 2040.00, 'completed', '2025-06-20 15:05:00'),
    ('pay-0022-0022-0022-000000000022', 'book-0022-0022-0022-000000000022', 'EUR', 'Stripe', 950.00, 'pending', NULL),
    ('pay-0023-0023-0023-000000000023', 'book-0023-0023-0023-000000000023', 'USD', 'PayPal', 855.00, 'pending', NULL),
    ('pay-0024-0024-0024-000000000024', 'book-0024-0024-0024-000000000024', 'USD', 'Stripe', 660.00, 'pending', NULL),
    ('pay-0025-0025-0025-000000000025', 'book-0025-0025-0025-000000000025', 'USD', 'Stripe', 980.00, 'pending', NULL),
    ('pay-0026-0026-0026-000000000026', 'book-0026-0026-0026-000000000026', 'GBP', 'PayPal', 1900.00, 'completed', '2025-05-20 16:35:00'),
    ('pay-0027-0027-0027-000000000027', 'book-0027-0027-0027-000000000027', 'USD', 'Stripe', 1400.00, 'completed', '2025-07-05 12:05:00'),
    ('pay-0028-0028-0028-000000000028', 'book-0028-0028-0028-000000000028', 'GBP', 'Stripe', 345.00, 'completed', '2025-04-30 10:50:00'),
    ('pay-0029-0029-0029-000000000029', 'book-0029-0029-0029-000000000029', 'GBP', 'PayPal', 225.00, 'completed', '2025-04-10 15:25:00'),
    ('pay-0030-0030-0030-000000000030', 'book-0030-0030-0030-000000000030', 'GBP', 'Stripe', 1180.00, 'pending', NULL),
    ('pay-0031-0031-0031-000000000031', 'book-0031-0031-0031-000000000031', 'GBP', 'Stripe', 285.00, 'completed', '2025-03-01 09:20:00'),
    ('pay-0032-0032-0032-000000000032', 'book-0032-0032-0032-000000000032', 'USD', 'PayPal', 900.00, 'completed', '2025-06-01 14:50:00'),
    ('pay-0033-0033-0033-000000000033', 'book-0033-0033-0033-000000000033', 'USD', 'Stripe', 4800.00, 'pending', NULL),
    ('pay-0034-0034-0034-000000000034', 'book-0034-0034-0034-000000000034', 'CHF', 'Stripe', 3010.00, 'pending', NULL),
    ('pay-0035-0035-0035-000000000035', 'book-0035-0035-0035-000000000035', 'AED', 'Stripe', 30000.00, 'pending', NULL);

-- Insert payouts (30+ entries for completed/confirmed bookings only)
INSERT INTO PAYOUT (payout_id, booking_id, host_user_id, currency_code, amount, status, released_at) VALUES 
    ('pout-0001-0001-0001-000000000001', 'book-0001-0001-0001-000000000001', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 'USD', 712.50, 'released', '2025-03-24 10:00:00'),
    ('pout-0002-0002-0002-000000000002', 'book-0002-0002-0002-000000000002', 'd4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', 'USD', 3325.00, 'held', NULL),
    ('pout-0003-0003-0003-000000000003', 'book-0003-0003-0003-000000000003', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'EUR', 1520.00, 'cancelled', NULL),
    ('pout-0004-0004-0004-000000000004', 'book-0004-0004-0004-000000000004', 'f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', 'JPY', 166250.00, 'released', '2025-06-26 09:00:00'),
    ('pout-0005-0005-0005-000000000005', 'book-0005-0005-0005-000000000005', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 'EUR', 2327.50, 'released', '2025-02-23 10:00:00'),
    ('pout-0006-0006-0006-000000000006', 'book-0006-0006-0006-000000000006', 'c5d6e7f8-a9b0-4c5d-2e3f-5a6b7c8d9e0f', 'EUR', 5890.00, 'held', NULL),
    ('pout-0007-0007-0007-000000000007', 'book-0007-0007-0007-000000000007', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 'USD', 7125.00, 'released', '2025-03-21 12:00:00'),
    ('pout-0008-0008-0008-000000000008', 'book-0008-0008-0008-000000000008', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'AUD', 1805.00, 'held', NULL),
    ('pout-0009-0009-0009-000000000009', 'book-0009-0009-0009-000000000009', 'd8e9f0a1-b2c3-4d5e-5f6a-8b9c0d1e2f3a', 'EUR', 831.25, 'held', NULL),
    ('pout-0010-0010-0010-000000000010', 'book-0010-0010-0010-000000000010', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'AUD', 783.75, 'released', '2025-01-21 11:00:00'),
    ('pout-0011-0011-0011-000000000011', 'book-0011-0011-0011-000000000011', 'e7f8a9b0-c1d2-4e5f-4a5b-7c8d9e0f1a2b', 'EUR', 589.00, 'held', NULL),
    ('pout-0012-0012-0012-000000000012', 'book-0012-0012-0012-000000000012', 'f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 'USD', 2850.00, 'released', '2025-02-18 10:00:00'),
    ('pout-0013-0013-0013-000000000013', 'book-0013-0013-0013-000000000013', 'd0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', 'EUR', 688.75, 'released', '2025-05-16 09:00:00'),
    ('pout-0014-0014-0014-000000000014', 'book-0014-0014-0014-000000000014', 'b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', 'USD', 2018.75, 'released', '2025-03-21 11:00:00'),
    ('pout-0015-0015-0015-000000000015', 'book-0015-0015-0015-000000000015', 'e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', 'AED', 13300.00, 'held', NULL),
    ('pout-0016-0016-0016-000000000016', 'book-0016-0016-0016-000000000016', 'e9f0a1b2-c3d4-4e5f-6a7b-9c0d1e2f3a4b', 'EUR', 2351.25, 'held', NULL),
    ('pout-0017-0017-0017-000000000017', 'book-0017-0017-0017-000000000017', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 'USD', 356.25, 'released', '2025-03-14 10:00:00'),
    ('pout-0018-0018-0018-000000000018', 'book-0018-0018-0018-000000000018', 'f8a9b0c1-d2e3-4f5a-5b6c-8d9e0f1a2b3c', 'USD', 741.00, 'released', '2025-06-15 09:00:00'),
    ('pout-0019-0019-0019-000000000019', 'book-0019-0019-0019-000000000019', 'a9b0c1d2-e3f4-4a5b-6c7d-9e0f1a2b3c4d', 'JPY', 53200.00, 'released', '2025-04-06 10:00:00'),
    ('pout-0020-0020-0020-000000000020', 'book-0020-0020-0020-000000000020', 'f4a5b6c7-d8e9-4f5a-1b2c-4d5e6f7a8b9c', 'USD', 836.00, 'released', '2025-05-20 09:00:00'),
    ('pout-0021-0021-0021-000000000021', 'book-0021-0021-0021-000000000021', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'EUR', 1938.00, 'held', NULL),
    ('pout-0026-0026-0026-000000000026', 'book-0026-0026-0026-000000000026', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 'GBP', 1805.00, 'held', NULL),
    ('pout-0027-0027-0027-000000000027', 'book-0027-0027-0027-000000000027', 'f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 'USD', 1330.00, 'held', NULL),
    ('pout-0028-0028-0028-000000000028', 'book-0028-0028-0028-000000000028', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'GBP', 327.75, 'released', '2025-06-19 10:00:00'),
    ('pout-0029-0029-0029-000000000029', 'book-0029-0029-0029-000000000029', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'GBP', 213.75, 'released', '2025-05-24 09:00:00'),
    ('pout-0031-0031-0031-000000000031', 'book-0031-0031-0031-000000000031', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 'GBP', 270.75, 'released', '2025-04-19 10:00:00'),
    ('pout-0032-0032-0032-000000000032', 'book-0032-0032-0032-000000000032', 'b2c3d4e5-f6a7-4b5c-9d0e-2f3a4b5c6d7e', 'USD', 855.00, 'held', NULL);

-- Insert reviews (40+ entries for completed bookings - bidirectional)
INSERT INTO REVIEW (review_id, booking_id, reviewer_user_id, reviewee_user_id, rating, comment, created_at) VALUES 
    -- Booking 1 reviews (guest reviews host, host reviews guest)
    ('rev-0001-0001-0001-000000000001', 'book-0001-0001-0001-000000000001', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 5, 'Amazing apartment in the heart of Manhattan! Sarah was a wonderful host, very responsive and helpful.', '2025-03-24 14:30:00'),
    ('rev-0001-0002-0002-000000000002', 'book-0001-0001-0001-000000000001', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 5, 'Ava was a great guest! Clean, respectful, and followed all house rules. Would host again.', '2025-03-25 10:15:00'),
    -- Booking 4 reviews
    ('rev-0004-0001-0001-000000000004', 'book-0004-0004-0004-000000000004', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 'f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', 5, 'Perfect Tokyo experience! Modern loft, great location near Shibuya. Mason was excellent!', '2025-06-26 11:00:00'),
    ('rev-0004-0002-0002-000000000005', 'book-0004-0004-0004-000000000004', 'f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 5, 'Olivia was a wonderful guest. Very tidy and communicative. Welcome back anytime!', '2025-06-27 09:30:00'),
    -- Booking 5 reviews
    ('rev-0005-0001-0001-000000000006', 'book-0005-0005-0005-000000000005', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 4, 'Beautiful alpine chalet with amazing ski access. Fireplace was perfect. Minor issue with heating but resolved quickly.', '2025-02-23 16:00:00'),
    ('rev-0005-0002-0002-000000000007', 'book-0005-0005-0005-000000000005', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 5, 'Sebastian and family were great guests. Left the place spotless. Highly recommend!', '2025-02-24 10:00:00'),
    -- Booking 7 reviews
    ('rev-0007-0001-0001-000000000008', 'book-0007-0007-0007-000000000007', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 5, 'Absolutely stunning Dubai penthouse! Evelyn was an amazing host. Best views ever!', '2025-03-21 15:30:00'),
    ('rev-0007-0002-0002-000000000009', 'book-0007-0007-0007-000000000007', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 5, 'Matthew was a perfect guest. Very professional and respectful. Would love to host again!', '2025-03-22 09:00:00'),
    -- Booking 10 reviews
    ('rev-0010-0001-0001-000000000010', 'book-0010-0010-0010-000000000010', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 5, 'Amazing beachside cabin! Woke up to the sound of waves. Liam was super helpful with local tips.', '2025-01-21 12:00:00'),
    ('rev-0010-0002-0002-000000000011', 'book-0010-0010-0010-000000000010', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 5, 'Lucas was an excellent guest. Very respectful of the property. Highly recommended!', '2025-01-22 10:30:00'),
    -- Booking 12 reviews
    ('rev-0012-0001-0001-000000000012', 'book-0012-0012-0012-000000000012', 'a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 'f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 5, 'Perfect Valentine getaway! Penthouse was luxurious and William was very accommodating.', '2025-02-18 11:00:00'),
    ('rev-0012-0002-0002-000000000013', 'book-0012-0012-0012-000000000012', 'f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 'a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 5, 'Mia was a fantastic guest. Very friendly and left everything perfect. Welcome back!', '2025-02-18 14:00:00'),
    -- Booking 13 reviews
    ('rev-0013-0001-0001-000000000014', 'book-0013-0013-0013-000000000013', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'd0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', 4, 'Great location in Rome, walking distance to everything. Apartment was nice but could use better WiFi.', '2025-05-16 14:00:00'),
    ('rev-0013-0002-0002-000000000015', 'book-0013-0013-0013-000000000013', 'd0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 5, 'Jackson was great! Easy to communicate with and respected the space. Thanks!', '2025-05-17 09:00:00'),
    -- Booking 14 reviews
    ('rev-0014-0001-0001-000000000016', 'book-0014-0014-0014-000000000014', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', 5, 'Beautiful Miami condo with resort amenities. Beach access was perfect! Alexander was wonderful.', '2025-03-21 13:00:00'),
    ('rev-0014-0002-0002-000000000017', 'book-0014-0014-0014-000000000014', 'b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 5, 'Scarlett was an amazing guest! Very considerate and friendly. Would definitely host again.', '2025-03-22 10:00:00'),
    -- Booking 17 reviews
    ('rev-0017-0001-0001-000000000018', 'book-0017-0017-0017-000000000017', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 5, 'Cozy Seattle cottage near Pike Place! Perfect for weekend getaway. Ethan was super helpful.', '2025-03-14 11:30:00'),
    ('rev-0017-0002-0002-000000000019', 'book-0017-0017-0017-000000000017', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 5, 'Matthew was a model guest. Clean, quiet, and very respectful. Highly recommend!', '2025-03-15 09:00:00'),
    -- Booking 18 reviews
    ('rev-0018-0001-0001-000000000020', 'book-0018-0018-0018-000000000018', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'f8a9b0c1-d2e3-4f5a-5b6c-8d9e0f1a2b3c', 4, 'Nice Boston condo in great location. Benjamin was responsive. Only issue was parking.', '2025-06-15 10:00:00'),
    ('rev-0018-0002-0002-000000000021', 'book-0018-0018-0018-000000000018', 'f8a9b0c1-d2e3-4f5a-5b6c-8d9e0f1a2b3c', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 5, 'Ava was wonderful! Great communication and left the place spotless. Thanks!', '2025-06-16 09:00:00'),
    -- Booking 19 reviews
    ('rev-0019-0001-0001-000000000022', 'book-0019-0019-0019-000000000019', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'a9b0c1d2-e3f4-4a5b-6c7d-9e0f1a2b3c4d', 5, 'Perfect Ginza studio for business trip! Clean, modern, great location. Harper was excellent!', '2025-04-06 11:00:00'),
    ('rev-0019-0002-0002-000000000023', 'book-0019-0019-0019-000000000019', 'a9b0c1d2-e3f4-4a5b-6c7d-9e0f1a2b3c4d', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 5, 'Ella was a great guest. Very professional and tidy. Welcome back anytime!', '2025-04-07 09:00:00'),
    -- Booking 20 reviews
    ('rev-0020-0001-0001-000000000024', 'book-0020-0020-0020-000000000020', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'f4a5b6c7-d8e9-4f5a-1b2c-4d5e6f7a8b9c', 5, 'Amazing Chicago apartment with lake views! Henry was very welcoming and helpful.', '2025-05-20 12:00:00'),
    ('rev-0020-0002-0002-000000000025', 'book-0020-0020-0020-000000000020', 'f4a5b6c7-d8e9-4f5a-1b2c-4d5e6f7a8b9c', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 5, 'Sebastian was a pleasure to host. Respectful and communicative. Highly recommend!', '2025-05-21 10:00:00'),
    -- Booking 28 reviews
    ('rev-0028-0001-0001-000000000026', 'book-0028-0028-0028-000000000028', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 5, 'Unique Abbey Road studio! Music themed and charming. Sophia was a great host!', '2025-06-19 11:00:00'),
    ('rev-0028-0002-0002-000000000027', 'book-0028-0028-0028-000000000028', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 5, 'Matthew was fantastic! Very respectful of the unique space. Would host again.', '2025-06-20 09:00:00'),
    -- Booking 29 reviews
    ('rev-0029-0001-0001-000000000028', 'book-0029-0029-0029-000000000029', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 4, 'Good Manchester location, clean private room. Shared spaces were nice. Liam was helpful.', '2025-05-24 10:00:00'),
    ('rev-0029-0002-0002-000000000029', 'book-0029-0029-0029-000000000029', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 5, 'Jackson was a great guest. Quiet and respectful. Thanks for staying!', '2025-05-25 09:00:00'),
    -- Booking 31 reviews
    ('rev-0031-0001-0001-000000000030', 'book-0031-0031-0031-000000000031', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 5, 'Perfect London flat! Emma was so welcoming and the location was ideal for exploring.', '2025-04-19 11:00:00'),
    ('rev-0031-0002-0002-000000000031', 'book-0031-0031-0031-000000000031', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 5, 'Ella was wonderful! Very tidy and friendly. Would love to host again!', '2025-04-20 09:00:00'),
    -- Additional reviews with varied ratings
    ('rev-0032-0001-0001-000000000032', 'book-0001-0001-0001-000000000001', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 3, 'Location was good but apartment needed some maintenance. Host was responsive to issues.', '2025-03-24 16:00:00'),
    ('rev-0033-0001-0001-000000000033', 'book-0005-0005-0005-000000000005', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 5, 'Incredible ski chalet! Perfect for our family winter vacation. Would definitely return!', '2025-02-24 15:00:00'),
    ('rev-0034-0001-0001-000000000034', 'book-0007-0007-0007-000000000007', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 4, 'Dubai penthouse was beautiful but AC was too cold. Otherwise perfect stay!', '2025-03-21 17:00:00'),
    ('rev-0035-0001-0001-000000000035', 'book-0010-0010-0010-000000000010', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 4, 'Great cabin, loved the beach access. Only wish was better kitchen equipment.', '2025-01-21 14:00:00'),
    ('rev-0036-0001-0001-000000000036', 'book-0013-0013-0013-000000000013', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'd0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', 5, 'Perfect Rome location! Walked everywhere. Noah was super helpful with restaurant recommendations.', '2025-05-16 16:00:00'),
    ('rev-0037-0001-0001-000000000037', 'book-0014-0014-0014-000000000014', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', 4, 'Lovely Miami Beach condo. Pool was amazing. Check-in process could be smoother.', '2025-03-21 15:00:00'),
    ('rev-0038-0001-0001-000000000038', 'book-0017-0017-0017-000000000017', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 5, 'Charming cottage, loved the Pike Place Market proximity. Perfect weekend escape!', '2025-03-14 13:00:00');

-- Insert conversations (30+ entries)
INSERT INTO CONVERSATION (conversation_id, guest_user_id, host_user_id, created_at) VALUES 
    ('conv-0001-0001-0001-000000000001', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', '2024-12-10 09:00:00'),
    ('conv-0002-0002-0002-000000000002', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 'd4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', '2025-06-01 10:30:00'),
    ('conv-0003-0003-0003-000000000003', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', '2025-05-01 14:00:00'),
    ('conv-0004-0004-0004-000000000004', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 'f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', '2025-04-01 08:00:00'),
    ('conv-0005-0005-0005-000000000005', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', '2024-11-01 16:00:00'),
    ('conv-0006-0006-0006-000000000006', 'a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 'c5d6e7f8-a9b0-4c5d-2e3f-5a6b7c8d9e0f', '2025-05-15 11:00:00'),
    ('conv-0007-0007-0007-000000000007', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', '2024-12-01 13:00:00'),
    ('conv-0008-0008-0008-000000000008', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', '2025-06-01 09:00:00'),
    ('conv-0009-0009-0009-000000000009', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'd8e9f0a1-b2c3-4d5e-5f6a-8b9c0d1e2f3a', '2025-07-01 12:00:00'),
    ('conv-0010-0010-0010-000000000010', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', '2024-10-20 15:00:00'),
    ('conv-0011-0011-0011-000000000011', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'e7f8a9b0-c1d2-4e5f-4a5b-7c8d9e0f1a2b', '2025-07-01 10:00:00'),
    ('conv-0012-0012-0012-000000000012', 'a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 'f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', '2024-12-01 14:00:00'),
    ('conv-0013-0013-0013-000000000013', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'd0e1f2a3-b4c5-4d5e-7f8a-0b1c2d3e4f5a', '2025-03-01 11:00:00'),
    ('conv-0014-0014-0014-000000000014', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'b0c1d2e3-f4a5-4b5c-7d8e-0f1a2b3c4d5e', '2025-01-05 09:00:00'),
    ('conv-0015-0015-0015-000000000015', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'e3f4a5b6-c7d8-4e5f-0a1b-3c4d5e6f7a8b', '2025-09-01 15:00:00'),
    ('conv-0016-0016-0016-000000000016', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'e9f0a1b2-c3d4-4e5f-6a7b-9c0d1e2f3a4b', '2025-05-20 10:00:00'),
    ('conv-0017-0017-0017-000000000017', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', '2025-01-20 12:00:00'),
    ('conv-0018-0018-0018-000000000018', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'f8a9b0c1-d2e3-4f5a-5b6c-8d9e0f1a2b3c', '2025-04-10 13:00:00'),
    ('conv-0019-0019-0019-000000000019', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'a9b0c1d2-e3f4-4a5b-6c7d-9e0f1a2b3c4d', '2025-02-01 08:00:00'),
    ('conv-0020-0020-0020-000000000020', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'f4a5b6c7-d8e9-4f5a-1b2c-4d5e6f7a8b9c', '2025-03-10 11:00:00'),
    ('conv-0021-0021-0021-000000000021', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', 'c7d8e9f0-a1b2-4c5d-4e5f-7a8b9c0d1e2f', '2025-06-01 14:00:00'),
    ('conv-0022-0022-0022-000000000022', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', '2025-11-15 09:00:00'),
    ('conv-0023-0023-0023-000000000023', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', '2025-01-10 16:00:00'),
    ('conv-0024-0024-0024-000000000024', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', '2025-02-20 10:00:00'),
    ('conv-0025-0025-0025-000000000025', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', '2025-10-15 14:00:00'),
    ('conv-0026-0026-0026-000000000026', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', '2025-05-01 11:00:00'),
    ('conv-0027-0027-0027-000000000027', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'e7f8a9b0-c1d2-4e5f-4a5b-7c8d9e0f1a2b', '2025-06-15 13:00:00'),
    ('conv-0028-0028-0028-000000000028', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', '2025-04-20 12:00:00'),
    ('conv-0029-0029-0029-000000000029', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', '2025-04-01 10:00:00'),
    ('conv-0030-0030-0030-000000000030', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', '2025-03-01 09:00:00');

-- Insert messages (50+ entries with reply threading)
INSERT INTO MESSAGE (message_id, conversation_id, sender_user_id, reply_to_message_id, body, sent_at) VALUES 
    -- Conversation 1 messages
    ('msg-0001-0001-0001-000000000001', 'conv-0001-0001-0001-000000000001', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', NULL, 'Hi Sarah! I love your Manhattan apartment. Is it available from Jan 5-12?', '2024-12-10 09:00:00'),
    ('msg-0001-0002-0002-000000000002', 'conv-0001-0001-0001-000000000001', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 'msg-0001-0001-0001-000000000001', 'Hi Ava! Yes, those dates are available. Would love to host you!', '2024-12-10 10:30:00'),
    ('msg-0001-0003-0003-000000000003', 'conv-0001-0001-0001-000000000001', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'msg-0001-0002-0002-000000000002', 'Perfect! Is there parking available? I am renting a car.', '2024-12-10 11:00:00'),
    ('msg-0001-0004-0004-000000000004', 'conv-0001-0001-0001-000000000001', 'a1b2c3d4-e5f6-4a5b-8c9d-1e2f3a4b5c6d', 'msg-0001-0003-0003-000000000003', 'There is street parking nearby. I can send you a parking guide!', '2024-12-10 11:15:00'),
    
    -- Conversation 2 messages
    ('msg-0002-0001-0001-000000000005', 'conv-0002-0002-0002-000000000002', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', NULL, 'Hello! Your Barcelona villa looks amazing. Can it accommodate 6 people?', '2025-06-01 10:30:00'),
    ('msg-0002-0002-0002-000000000006', 'conv-0002-0002-0002-000000000002', 'd4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', 'msg-0002-0001-0001-000000000005', 'Absolutely! The villa has 3 bedrooms and can sleep up to 8 guests comfortably.', '2025-06-01 11:00:00'),
    ('msg-0002-0003-0003-000000000007', 'conv-0002-0002-0002-000000000002', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 'msg-0002-0002-0002-000000000006', 'Wonderful! Is the pool heated?', '2025-06-01 11:30:00'),
    ('msg-0002-0004-0004-000000000008', 'conv-0002-0002-0002-000000000002', 'd4e5f6a7-b8c9-4d5e-1f2a-4b5c6d7e8f9a', 'msg-0002-0003-0003-000000000007', 'Yes! The pool is heated year-round. Perfect for evening swims!', '2025-06-01 12:00:00'),
    
    -- Conversation 3 messages
    ('msg-0003-0001-0001-000000000009', 'conv-0003-0003-0003-000000000003', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', NULL, 'Hi Sophia! What is the cancellation policy for your London flat?', '2025-05-01 14:00:00'),
    ('msg-0003-0002-0002-000000000010', 'conv-0003-0003-0003-000000000003', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'msg-0003-0001-0001-000000000009', 'Hi Jackson! Free cancellation up to 48 hours before check-in.', '2025-05-01 14:30:00'),
    
    -- Conversation 4 messages
    ('msg-0004-0001-0001-000000000011', 'conv-0004-0004-0004-000000000004', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', NULL, 'Hi Mason! Does your Tokyo loft have a workspace with good internet?', '2025-04-01 08:00:00'),
    ('msg-0004-0002-0002-000000000012', 'conv-0004-0004-0004-000000000004', 'f2a3b4c5-d6e7-4f5a-9b0c-2d3e4f5a6b7c', 'msg-0004-0001-0001-000000000011', 'Yes! High-speed fiber internet and a dedicated desk area. Perfect for remote work!', '2025-04-01 09:00:00'),
    ('msg-0004-0003-0003-000000000013', 'conv-0004-0004-0004-000000000004', 'e5f6a7b8-c9d0-4e5f-2a3b-5c6d7e8f9a0b', 'msg-0004-0002-0002-000000000012', 'That sounds perfect! I will book it now.', '2025-04-01 09:30:00'),
    
    -- Conversation 5 messages
    ('msg-0005-0001-0001-000000000014', 'conv-0005-0005-0005-000000000005', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', NULL, 'Hello! Is ski equipment rental available nearby your chalet?', '2024-11-01 16:00:00'),
    ('msg-0005-0002-0002-000000000015', 'conv-0005-0005-0005-000000000005', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 'msg-0005-0001-0001-000000000014', 'Yes! There is a ski shop 5 minutes walk away. I can help arrange rentals if needed.', '2024-11-01 17:00:00'),
    ('msg-0005-0003-0003-000000000016', 'conv-0005-0005-0005-000000000005', 'd2e3f4a5-b6c7-4d5e-9f0a-2b3c4d5e6f7a', 'msg-0005-0002-0002-000000000015', 'That would be great! We need equipment for 4 people.', '2024-11-01 17:30:00'),
    
    -- Conversation 7 messages
    ('msg-0007-0001-0001-000000000017', 'conv-0007-0007-0007-000000000007', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', NULL, 'Your Dubai penthouse looks incredible! What floor is it on?', '2024-12-01 13:00:00'),
    ('msg-0007-0002-0002-000000000018', 'conv-0007-0007-0007-000000000007', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 'msg-0007-0001-0001-000000000017', 'Thank you! It is on the 42nd floor with panoramic views of the Marina.', '2024-12-01 13:30:00'),
    ('msg-0007-0003-0003-000000000019', 'conv-0007-0007-0007-000000000007', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'msg-0007-0002-0002-000000000018', 'Wow! Can we have early check-in for our anniversary?', '2024-12-01 14:00:00'),
    ('msg-0007-0004-0004-000000000020', 'conv-0007-0007-0007-000000000007', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 'msg-0007-0003-0003-000000000019', 'Absolutely! I can arrange 10am check-in. Congratulations!', '2024-12-01 14:15:00'),
    
    -- Conversation 10 messages
    ('msg-0010-0001-0001-000000000021', 'conv-0010-0010-0010-000000000010', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', NULL, 'Hi Liam! Is the cabin directly on the beach?', '2024-10-20 15:00:00'),
    ('msg-0010-0002-0002-000000000022', 'conv-0010-0010-0010-000000000010', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'msg-0010-0001-0001-000000000021', 'Yes! Just steps from the sand. Wake up to ocean views!', '2024-10-20 15:30:00'),
    ('msg-0010-0003-0003-000000000023', 'conv-0010-0010-0010-000000000010', 'd6e7f8a9-b0c1-4d5e-3f4a-6b7c8d9e0f1a', 'msg-0010-0002-0002-000000000022', 'Perfect! Booking now for New Year week!', '2024-10-20 16:00:00'),
    
    -- Conversation 12 messages
    ('msg-0012-0001-0001-000000000024', 'conv-0012-0012-0012-000000000012', 'a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', NULL, 'Hi William! Planning a romantic Valentine stay. Any special touches you offer?', '2024-12-01 14:00:00'),
    ('msg-0012-0002-0002-000000000025', 'conv-0012-0012-0012-000000000012', 'f6a7b8c9-d0e1-4f5a-3b4c-6d7e8f9a0b1c', 'msg-0012-0001-0001-000000000024', 'I can arrange champagne and roses for your arrival! Welcome package included.', '2024-12-01 14:30:00'),
    ('msg-0012-0003-0003-000000000026', 'conv-0012-0012-0012-000000000012', 'a3b4c5d6-e7f8-4a5b-0c1d-3e4f5a6b7c8d', 'msg-0012-0002-0002-000000000025', 'That sounds wonderful! Yes please!', '2024-12-01 15:00:00'),
    
    -- Conversation 17 messages
    ('msg-0017-0001-0001-000000000027', 'conv-0017-0017-0017-000000000017', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', NULL, 'Hi Ethan! Is your Seattle cottage pet-friendly?', '2025-01-20 12:00:00'),
    ('msg-0017-0002-0002-000000000028', 'conv-0017-0017-0017-000000000017', 'b4c5d6e7-f8a9-4b5c-1d2e-4f5a6b7c8d9e', 'msg-0017-0001-0001-000000000027', 'Unfortunately no pets allowed, sorry! But the cottage is great for couples.', '2025-01-20 12:30:00'),
    
    -- Conversation 18 messages  
    ('msg-0018-0001-0001-000000000029', 'conv-0018-0018-0018-000000000018', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', NULL, 'Hi Benjamin! Does the Boston condo have dedicated parking?', '2025-04-10 13:00:00'),
    ('msg-0018-0002-0002-000000000030', 'conv-0018-0018-0018-000000000018', 'f8a9b0c1-d2e3-4f5a-5b6c-8d9e0f1a2b3c', 'msg-0018-0001-0001-000000000029', 'Yes! One reserved parking spot in the building garage.', '2025-04-10 13:30:00'),
    ('msg-0018-0003-0003-000000000031', 'conv-0018-0018-0018-000000000018', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'msg-0018-0002-0002-000000000030', 'Great! That is exactly what I needed to know.', '2025-04-10 14:00:00'),
    
    -- Conversation 22 messages
    ('msg-0022-0001-0001-000000000032', 'conv-0022-0022-0022-000000000022', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', NULL, 'Hello! Can we check in early around 11am? Arriving from France.', '2025-11-15 09:00:00'),
    ('msg-0022-0002-0002-000000000033', 'conv-0022-0022-0022-000000000022', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'msg-0022-0001-0001-000000000032', 'Let me check with the cleaning team. I will confirm by tomorrow!', '2025-11-15 10:00:00'),
    ('msg-0022-0003-0003-000000000034', 'conv-0022-0022-0022-000000000022', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'msg-0022-0002-0002-000000000033', 'Good news! 11am early check-in is confirmed. See you soon!', '2025-11-16 09:00:00'),
    
    -- Conversation 23 messages
    ('msg-0023-0001-0001-000000000035', 'conv-0023-0023-0023-000000000023', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', NULL, 'Hi! Can you recommend ski equipment rental shops?', '2025-01-10 16:00:00'),
    ('msg-0023-0002-0002-000000000036', 'conv-0023-0023-0023-000000000023', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 'msg-0023-0001-0001-000000000035', 'Absolutely! Alpine Sports is 5 min away. I have a 15% discount code for you!', '2025-01-10 16:30:00'),
    ('msg-0023-0003-0003-000000000037', 'conv-0023-0023-0023-000000000023', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'msg-0023-0002-0002-000000000036', 'Perfect! Please send me the code and their contact info.', '2025-01-10 17:00:00'),
    ('msg-0023-0004-0004-000000000038', 'conv-0023-0023-0023-000000000023', 'e1f2a3b4-c5d6-4e5f-8a9b-1c2d3e4f5a6b', 'msg-0023-0003-0003-000000000037', 'Sent to your email! Use code CHALET15 for the discount.', '2025-01-10 17:15:00'),
    
    -- Conversation 24 messages
    ('msg-0024-0001-0001-000000000039', 'conv-0024-0024-0024-000000000024', 'b6c7d8e9-f0a1-4b5c-3d4e-6f7a8b9c0d1e', NULL, 'Is the infinity pool accessible 24/7?', '2025-02-20 10:00:00'),
    ('msg-0024-0002-0002-000000000040', 'conv-0024-0024-0024-000000000024', 'c1d2e3f4-a5b6-4c5d-8e9f-1a2b3c4d5e6f', 'msg-0024-0001-0001-000000000039', 'Yes! Pool is open 24 hours. Heated and beautifully lit at night.', '2025-02-20 10:30:00'),
    
    -- Conversation 25 messages
    ('msg-0025-0001-0001-000000000041', 'conv-0025-0025-0025-000000000025', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', NULL, 'Hi! Does the beach cabin have a BBQ grill?', '2025-10-15 14:00:00'),
    ('msg-0025-0002-0002-000000000042', 'conv-0025-0025-0025-000000000025', 'b8c9d0e1-f2a3-4b5c-5d6e-8f9a0b1c2d3e', 'msg-0025-0001-0001-000000000041', 'Yes! Gas BBQ on the deck with ocean views. Propane included!', '2025-10-15 14:30:00'),
    ('msg-0025-0003-0003-000000000043', 'conv-0025-0025-0025-000000000025', 'c9d0e1f2-a3b4-4c5d-6e7f-9a0b1c2d3e4f', 'msg-0025-0002-0002-000000000042', 'Fantastic! Planning a beach BBQ dinner!', '2025-10-15 15:00:00'),
    
    -- Conversation 28 messages
    ('msg-0028-0001-0001-000000000044', 'conv-0028-0028-0028-000000000028', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', NULL, 'Love the Abbey Road theme! Are there any musical instruments?', '2025-04-20 12:00:00'),
    ('msg-0028-0002-0002-000000000045', 'conv-0028-0028-0028-000000000028', 'a7b8c9d0-e1f2-4a5b-4c5d-7e8f9a0b1c2d', 'msg-0028-0001-0001-000000000044', 'Yes! Acoustic guitar and keyboard. Plus vinyl collection with Beatles albums!', '2025-04-20 12:30:00'),
    ('msg-0028-0003-0003-000000000046', 'conv-0028-0028-0028-000000000028', 'f0a1b2c3-d4e5-4f5a-7b8c-0d1e2f3a4b5c', 'msg-0028-0002-0002-000000000045', 'This is perfect! Booking right now for May!', '2025-04-20 13:00:00'),
    
    -- Conversation 30 messages
    ('msg-0030-0001-0001-000000000047', 'conv-0030-0030-0030-000000000030', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', NULL, 'Hi Emma! How far is the flat from Camden Market?', '2025-03-01 09:00:00'),
    ('msg-0030-0002-0002-000000000048', 'conv-0030-0030-0030-000000000030', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 'msg-0030-0001-0001-000000000047', 'Just a 5-minute walk! Perfect location for exploring Camden.', '2025-03-01 09:30:00'),
    ('msg-0030-0003-0003-000000000049', 'conv-0030-0030-0030-000000000030', 'a5b6c7d8-e9f0-4a5b-2c3d-5e6f7a8b9c0d', 'msg-0030-0002-0002-000000000048', 'Excellent! Are there good restaurants nearby?', '2025-03-01 10:00:00'),
    ('msg-0030-0004-0004-000000000050', 'conv-0030-0030-0030-000000000030', 'c3d4e5f6-a7b8-4c5d-0e1f-3a4b5c6d7e8f', 'msg-0030-0003-0003-000000000049', 'Tons! I will send you my favorite local spots list when you arrive!', '2025-03-01 10:15:00');

-- ================
-- END OF SEED DATA
-- ================