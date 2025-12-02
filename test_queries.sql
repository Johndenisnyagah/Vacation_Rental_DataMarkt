-- =====================================================
-- VACATION RENTAL PLATFORM - TEST QUERIES
-- =====================================================
-- Author: John Denis Nyagah
-- Project: Database Development and Modelling - Phase 2
-- Database: MySQL 8.0+
-- Description:
--   This file contains test queries for all 24 tables in the
--   vacation rental database. Each query demonstrates that the
--   table is populated and that foreign key relationships work.
--
-- Usage:
--   1. Ensure database-schema.sql has been executed
--   2. Ensure seed_data.sql has been executed
--   3. Run queries individually or as a batch
--
-- Query Types:
--   - Lookup tables: Simple SELECT with LIMIT
--   - Relational tables: SELECT with JOINs to verify relationships
--   - All queries use meaningful column selections
-- =====================================================

USE vacation_rental;

-- =====================================================
-- TEST QUERIES: LOOKUP TABLES
-- =====================================================

-- -----------------------------------------------------
-- Table: ROLE
-- Purpose: Verify system roles are populated
-- -----------------------------------------------------
SELECT 
    role_id,
    role_name
FROM ROLE
ORDER BY role_id
LIMIT 10;

-- -----------------------------------------------------
-- Table: CURRENCY
-- Purpose: Verify multi-currency support is available
-- -----------------------------------------------------
SELECT 
    currency_code,
    name AS currency_name,
    symbol
FROM CURRENCY
ORDER BY currency_code
LIMIT 10;

-- -----------------------------------------------------
-- Table: PROPERTYTYPE
-- Purpose: Verify property type classifications exist
-- -----------------------------------------------------
SELECT 
    property_type_id,
    name AS property_type
FROM PROPERTYTYPE
ORDER BY name
LIMIT 10;

-- -----------------------------------------------------
-- Table: ROOMTYPE
-- Purpose: Verify room type options are available
-- -----------------------------------------------------
SELECT 
    room_type_id,
    name AS room_type
FROM ROOMTYPE
ORDER BY name
LIMIT 10;

-- -----------------------------------------------------
-- Table: SEASON
-- Purpose: Verify seasonal pricing periods are defined
-- -----------------------------------------------------
SELECT 
    season_id,
    name AS season_name,
    start_date,
    end_date
FROM SEASON
ORDER BY start_date
LIMIT 10;

-- -----------------------------------------------------
-- Table: AMENITY
-- Purpose: Verify amenity catalog is populated
-- -----------------------------------------------------
SELECT 
    amenity_id,
    name AS amenity_name,
    category
FROM AMENITY
ORDER BY category, name
LIMIT 15;

-- =====================================================
-- TEST QUERIES: GEOGRAPHY & LOCALIZATION
-- =====================================================

-- -----------------------------------------------------
-- Table: COUNTRY
-- Purpose: Verify countries with currency associations
-- -----------------------------------------------------
SELECT 
    c.country_code,
    c.name AS country_name,
    c.continent,
    cu.currency_code,
    cu.symbol
FROM COUNTRY c
JOIN CURRENCY cu ON c.currency_code = cu.currency_code
ORDER BY c.name
LIMIT 10;

-- -----------------------------------------------------
-- Table: CITY
-- Purpose: Verify cities are linked to countries
-- -----------------------------------------------------
SELECT 
    ci.city_id,
    ci.name AS city_name,
    co.name AS country_name,
    co.country_code
FROM CITY ci
JOIN COUNTRY co ON ci.country_code = co.country_code
ORDER BY ci.name
LIMIT 10;

-- -----------------------------------------------------
-- Table: STREET
-- Purpose: Verify streets are linked to cities
-- -----------------------------------------------------
SELECT 
    s.street_id,
    s.name AS street_name,
    ci.name AS city_name,
    co.name AS country_name
FROM STREET s
JOIN CITY ci ON s.city_id = ci.city_id
JOIN COUNTRY co ON ci.country_code = co.country_code
ORDER BY s.name
LIMIT 10;

-- -----------------------------------------------------
-- Table: ADDRESS
-- Purpose: Verify complete address hierarchy
-- -----------------------------------------------------
SELECT 
    a.address_id,
    a.address_line1,
    a.postal_code,
    s.name AS street_name,
    ci.name AS city_name,
    co.name AS country_name
FROM ADDRESS a
JOIN STREET s ON a.street_id = s.street_id
JOIN CITY ci ON a.city_id = ci.city_id
JOIN COUNTRY co ON a.country_code = co.country_code
ORDER BY co.name, ci.name
LIMIT 10;

-- =====================================================
-- TEST QUERIES: USER MANAGEMENT
-- =====================================================

-- -----------------------------------------------------
-- Table: USER
-- Purpose: Verify user accounts are created
-- -----------------------------------------------------
SELECT 
    user_id,
    first_name,
    last_name,
    email,
    contact_number,
    created_at,
    is_active
FROM USER
ORDER BY created_at DESC
LIMIT 10;

-- -----------------------------------------------------
-- Table: PROFILE
-- Purpose: Verify user profiles with 1:1 relationship to USER
-- -----------------------------------------------------
SELECT 
    u.user_id,
    u.first_name,
    u.last_name,
    p.bio,
    p.birthdate,
    p.government_id_verified
FROM USER u
JOIN PROFILE p ON u.user_id = p.user_id
ORDER BY u.created_at DESC
LIMIT 10;

-- -----------------------------------------------------
-- Table: USERROLE
-- Purpose: Verify many-to-many relationship between users and roles
-- -----------------------------------------------------
SELECT 
    u.first_name,
    u.last_name,
    u.email,
    r.role_name,
    ur.assigned_at
FROM USERROLE ur
JOIN USER u ON ur.user_id = u.user_id
JOIN ROLE r ON ur.role_id = r.role_id
ORDER BY u.last_name, r.role_name
LIMIT 15;

-- =====================================================
-- TEST QUERIES: PROPERTY LISTINGS
-- =====================================================

-- -----------------------------------------------------
-- Table: LISTING
-- Purpose: Verify listings with host, address, and property details
-- -----------------------------------------------------
SELECT 
    l.listing_id,
    l.title,
    CONCAT(u.first_name, ' ', u.last_name) AS host_name,
    pt.name AS property_type,
    rt.name AS room_type,
    l.capacity,
    l.bedrooms,
    l.bathrooms,
    l.base_price,
    l.cancellation_policy,
    ci.name AS city
FROM LISTING l
JOIN USER u ON l.host_user_id = u.user_id
JOIN PROPERTYTYPE pt ON l.property_type_id = pt.property_type_id
JOIN ROOMTYPE rt ON l.room_type_id = rt.room_type_id
JOIN ADDRESS a ON l.address_id = a.address_id
JOIN CITY ci ON a.city_id = ci.city_id
WHERE l.is_active = 1
ORDER BY l.created_at DESC
LIMIT 10;

-- -----------------------------------------------------
-- Table: LISTINGPHOTO
-- Purpose: Verify listing photos are associated with listings
-- -----------------------------------------------------
SELECT 
    lp.photo_id,
    l.title AS listing_title,
    lp.caption,
    lp.sort_order,
    lp.url
FROM LISTINGPHOTO lp
JOIN LISTING l ON lp.listing_id = l.listing_id
ORDER BY l.title, lp.sort_order
LIMIT 10;

-- -----------------------------------------------------
-- Table: LISTINGAMENITY
-- Purpose: Verify many-to-many relationship between listings and amenities
-- Includes: Amenity count per listing
-- -----------------------------------------------------
SELECT 
    l.title AS listing_title,
    a.name AS amenity_name,
    a.category AS amenity_category,
    la.is_included
FROM LISTINGAMENITY la
JOIN LISTING l ON la.listing_id = l.listing_id
JOIN AMENITY a ON la.amenity_id = a.amenity_id
WHERE la.is_included = 1
ORDER BY l.title, a.category, a.name
LIMIT 20;

-- Amenity Summary: Count amenities per listing
SELECT 
    l.title AS listing_title,
    COUNT(*) AS total_amenities
FROM LISTINGAMENITY la
JOIN LISTING l ON la.listing_id = l.listing_id
WHERE la.is_included = 1
GROUP BY l.listing_id, l.title
ORDER BY total_amenities DESC
LIMIT 10;

-- =====================================================
-- TEST QUERIES: PRICING & AVAILABILITY
-- =====================================================

-- -----------------------------------------------------
-- Table: PRICINGRULE
-- Purpose: Verify ternary relationship (listing, season, currency)
-- -----------------------------------------------------
SELECT 
    l.title AS listing_title,
    s.name AS season_name,
    cu.currency_code,
    pr.price,
    pr.min_nights,
    pr.max_nights
FROM PRICINGRULE pr
JOIN LISTING l ON pr.listing_id = l.listing_id
JOIN SEASON s ON pr.season_id = s.season_id
JOIN CURRENCY cu ON pr.currency_code = cu.currency_code
ORDER BY l.title, s.start_date, cu.currency_code
LIMIT 15;

-- -----------------------------------------------------
-- Table: CALENDARAVAILABILITY
-- Purpose: Verify daily availability calendar with price overrides
-- Includes: Availability count by listing
-- -----------------------------------------------------
SELECT 
    l.title AS listing_title,
    ca.date,
    ca.is_available,
    ca.override_price,
    CASE 
        WHEN ca.override_price IS NOT NULL THEN 'Special Price'
        ELSE 'Base Price'
    END AS pricing_type
FROM CALENDARAVAILABILITY ca
JOIN LISTING l ON ca.listing_id = l.listing_id
WHERE ca.date >= '2025-01-01'
ORDER BY l.title, ca.date
LIMIT 15;

-- Availability Summary: Count available days per listing
SELECT 
    l.title AS listing_title,
    COUNT(*) AS total_calendar_entries,
    SUM(CASE WHEN ca.is_available = 1 THEN 1 ELSE 0 END) AS available_days,
    SUM(CASE WHEN ca.override_price IS NOT NULL THEN 1 ELSE 0 END) AS special_pricing_days
FROM CALENDARAVAILABILITY ca
JOIN LISTING l ON ca.listing_id = l.listing_id
GROUP BY l.listing_id, l.title
ORDER BY total_calendar_entries DESC
LIMIT 10;

-- =====================================================
-- TEST QUERIES: BOOKINGS & TRANSACTIONS
-- =====================================================

-- -----------------------------------------------------
-- Table: BOOKING
-- Purpose: Verify bookings with guest, listing, and currency details
-- Includes: Booking count by status
-- -----------------------------------------------------
SELECT 
    b.booking_id,
    CONCAT(guest.first_name, ' ', guest.last_name) AS guest_name,
    l.title AS listing_title,
    CONCAT(host.first_name, ' ', host.last_name) AS host_name,
    b.check_in,
    b.check_out,
    b.guests,
    b.total_amount,
    b.currency_code,
    b.status,
    b.booked_at
FROM BOOKING b
JOIN USER guest ON b.guest_user_id = guest.user_id
JOIN LISTING l ON b.listing_id = l.listing_id
JOIN USER host ON l.host_user_id = host.user_id
ORDER BY b.booked_at DESC
LIMIT 10;

-- Booking Summary: Count by status
SELECT 
    status,
    COUNT(*) AS booking_count,
    SUM(total_amount) AS total_revenue
FROM BOOKING
GROUP BY status
ORDER BY booking_count DESC;

-- -----------------------------------------------------
-- Table: PAYMENT
-- Purpose: Verify payments are linked to bookings
-- -----------------------------------------------------
SELECT 
    p.payment_id,
    b.booking_id,
    CONCAT(u.first_name, ' ', u.last_name) AS guest_name,
    l.title AS listing_title,
    p.amount,
    p.currency_code,
    p.provider,
    p.status,
    p.paid_at
FROM PAYMENT p
JOIN BOOKING b ON p.booking_id = b.booking_id
JOIN USER u ON b.guest_user_id = u.user_id
JOIN LISTING l ON b.listing_id = l.listing_id
ORDER BY p.paid_at DESC
LIMIT 10;

-- -----------------------------------------------------
-- Table: PAYOUT
-- Purpose: Verify payouts to hosts for completed bookings
-- -----------------------------------------------------
SELECT 
    po.payout_id,
    b.booking_id,
    CONCAT(host.first_name, ' ', host.last_name) AS host_name,
    l.title AS listing_title,
    po.amount,
    po.currency_code,
    po.status,
    po.released_at
FROM PAYOUT po
JOIN BOOKING b ON po.booking_id = b.booking_id
JOIN USER host ON po.host_user_id = host.user_id
JOIN LISTING l ON b.listing_id = l.listing_id
ORDER BY po.released_at DESC
LIMIT 10;

-- -----------------------------------------------------
-- Table: REVIEW
-- Purpose: Verify bidirectional review system (guest ↔ host)
-- -----------------------------------------------------
SELECT 
    r.review_id,
    CONCAT(reviewer.first_name, ' ', reviewer.last_name) AS reviewer_name,
    CONCAT(reviewee.first_name, ' ', reviewee.last_name) AS reviewee_name,
    b.booking_id,
    l.title AS listing_title,
    r.rating,
    LEFT(r.comment, 50) AS comment_preview,
    r.created_at
FROM REVIEW r
JOIN USER reviewer ON r.reviewer_user_id = reviewer.user_id
JOIN USER reviewee ON r.reviewee_user_id = reviewee.user_id
JOIN BOOKING b ON r.booking_id = b.booking_id
JOIN LISTING l ON b.listing_id = l.listing_id
ORDER BY r.created_at DESC
LIMIT 10;

-- =====================================================
-- TEST QUERIES: COMMUNICATION
-- =====================================================

-- -----------------------------------------------------
-- Table: CONVERSATION
-- Purpose: Verify conversations between guests and hosts
-- -----------------------------------------------------
SELECT 
    c.conversation_id,
    CONCAT(guest.first_name, ' ', guest.last_name) AS guest_name,
    CONCAT(host.first_name, ' ', host.last_name) AS host_name,
    c.created_at
FROM CONVERSATION c
JOIN USER guest ON c.guest_user_id = guest.user_id
JOIN USER host ON c.host_user_id = host.user_id
ORDER BY c.created_at DESC
LIMIT 10;

-- -----------------------------------------------------
-- Table: MESSAGE
-- Purpose: Verify messages within conversations
-- -----------------------------------------------------
SELECT 
    m.message_id,
    c.conversation_id,
    CONCAT(sender.first_name, ' ', sender.last_name) AS sender_name,
    LEFT(m.body, 60) AS message_preview,
    m.sent_at
FROM MESSAGE m
JOIN CONVERSATION c ON m.conversation_id = c.conversation_id
JOIN USER sender ON m.sender_user_id = sender.user_id
ORDER BY m.sent_at DESC
LIMIT 10;

-- =====================================================
-- END OF TEST QUERIES
-- =====================================================
-- Total Tables Tested: 24
-- All foreign key relationships verified through JOINs
-- All queries use meaningful column selections
-- =====================================================
