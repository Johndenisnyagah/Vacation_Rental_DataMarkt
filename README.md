# Vacation Rental Platform - Database Project

## Project Overview

Complete relational database for an **Airbnb-style vacation rental marketplace** with property listings, multi-currency bookings, seasonal pricing, payment processing, reviews, and messaging.

**Author:** John Denis Nyagah  
**Course:** Database Development and Modelling - Phase 2  
**Database:** MySQL 8.0+

---

## Project Files

### 1. `database-schema.sql` (749 lines)
**Database schema with 24 tables organized into 6 logical domains:**

- **User Management:** USER, PROFILE, ROLE, USERROLE
- **Geography:** CURRENCY, COUNTRY, CITY, STREET, ADDRESS
- **Listings:** PROPERTYTYPE, ROOMTYPE, LISTING, AMENITY, LISTINGAMENITY, LISTINGPHOTO
- **Pricing:** SEASON, PRICINGRULE, CALENDARAVAILABILITY
- **Transactions:** BOOKING, PAYMENT, PAYOUT, REVIEW
- **Communication:** CONVERSATION, MESSAGE

**Key Features:**
- 35+ foreign key relationships with CASCADE/RESTRICT policies
- 21+ CHECK constraints for data validation
- 48+ indexes for query optimization
- UUID primary keys for distributed systems
- ISO 4217 (currency) and ISO 3166-1 (country) standards
- ENUM for cancellation policies (Flexible, Moderate, Strict, Super Strict)

### 2. `seed_data.sql` (1,256 lines)
**Comprehensive test data for all 24 tables:**

- 30+ currencies, 34 countries, 49 cities
- 31 users with profiles and role assignments
- 32 property listings across 8+ countries
- 140+ listing-amenity associations
- 65+ seasonal pricing rules (multi-currency)
- 88+ calendar availability entries
- 35 bookings with payments, payouts, and 38 reviews
- 30 conversations with 50 messages

**Data Quality:**
- Realistic names, addresses, and contact information
- Pre-generated UUIDs for referential integrity
- Dependency-ordered inserts (foreign keys validated)
- All dates use ISO format (YYYY-MM-DD)
- **Note:** Image URLs (profile photos, listing images) are placeholder/dummy URLs for demonstration purposes
  - Format: `https://cdn.vacation-rental.com/...` (fictional CDN)
  - In production, replace with actual CDN/cloud storage URLs (AWS S3, Cloudinary, etc.)

### 3. `test_queries.sql` (480+ lines)
**24 test queries - one per table with JOINs to verify relationships:**

**Simple Queries (Lookup Tables):**
- ROLE, CURRENCY, PROPERTYTYPE, ROOMTYPE, SEASON, AMENITY

**Relational Queries with JOINs:**
- Geographic hierarchy: COUNTRY → CITY → STREET → ADDRESS
- User profiles: USER ↔ PROFILE ↔ USERROLE ↔ ROLE
- Listing details: LISTING → USER + PROPERTYTYPE + ROOMTYPE + ADDRESS
- Amenities: LISTINGAMENITY → LISTING + AMENITY
- Pricing: PRICINGRULE → LISTING + SEASON + CURRENCY (ternary)
- Bookings: BOOKING → Guest + LISTING + Host
- Financial: PAYMENT/PAYOUT → BOOKING + USER + LISTING
- Reviews: REVIEW → Reviewer + Reviewee + BOOKING (bidirectional)
- Messaging: MESSAGE → CONVERSATION → Guest + Host

**Bonus Features:**
- COUNT(*) aggregations (booking statistics, amenity counts, availability metrics)
- GROUP BY examples with SUM()
- All queries include ORDER BY and LIMIT for clean output

---

## Quick Start

### Setup Instructions
```sql
-- 1. Create database and tables
SOURCE database-schema.sql;

-- 2. Populate with test data
SOURCE seed_data.sql;

-- 3. Run test queries
SOURCE test_queries.sql;

-- 4. Verify row counts
SELECT 'USER' AS table_name, COUNT(*) AS rows FROM USER
UNION ALL
SELECT 'LISTING', COUNT(*) FROM LISTING
UNION ALL
SELECT 'BOOKING', COUNT(*) FROM BOOKING;
```

---

## Key Design Highlights

### Ternary Relationship
`PRICINGRULE` demonstrates a **ternary relationship**:
- **LISTING** (which property)
- **SEASON** (which time period)
- **CURRENCY** (which currency)
- Composite PK: `(listing_id, season_id, currency_code)`

### Bidirectional Reviews
`REVIEW` supports guest → host AND host → guest:
- `reviewer_user_id` - person writing review
- `reviewee_user_id` - person being reviewed
- Same booking can have 2 reviews (one from each party)

### Self-Referential Relationship
`USER.referred_by_user_id` → `USER.user_id`:
- Tracks referral program
- Allows recursive queries to find referral chains

### Denormalization Trade-off
`ADDRESS.country_code` is intentionally redundant:
- Improves query performance (avoids joins for country filtering)
- Enables efficient reporting and grouping
- Trade-off: Slight data redundancy for major performance gain

---

## Database Statistics

| Metric | Count |
|--------|-------|
| Tables | 24 |
| Foreign Keys | 35+ |
| Indexes | 48+ |
| CHECK Constraints | 21+ |
| Test Data Rows | 900+ |
| Test Queries | 24 |

---

## Technologies

- **Database:** MySQL 8.0+
- **Character Set:** UTF8MB4 (full Unicode support)
- **Collation:** utf8mb4_unicode_ci
- **Storage Engine:** InnoDB (ACID compliance, foreign keys)

---

## Project Status

✅ **Phase 1:** Schema design (24 tables, constraints, indexes)  
✅ **Phase 2:** Seed data (900+ rows across all tables)  
✅ **Phase 3:** Test queries (24 queries with JOINs and aggregations)  
✅ **Ready for:** Presentation and demonstration

---

## License

This project is for educational purposes as part of Database Development and Modelling coursework.## Additional Resources

### File Structure

```
ERM model/
├── DATABASE-MODEL.mmd              # Mermaid ER diagram (source of truth)
├── DATABASE-MODELLING.drawio       # Draw.io visual diagram
├── database-schema.sql             # Complete SQL schema with documentation
└── README.md                       # This file
```

### Related Documentation

- [MySQL 8.0 Reference Manual](https://dev.mysql.com/doc/refman/8.0/en/)
- [Database Normalization](https://en.wikipedia.org/wiki/Database_normalization)
- [UUID Best Practices](https://www.percona.com/blog/2019/11/22/uuids-are-popular-but-bad-for-performance-lets-discuss/)
- [Mermaid ER Diagram Syntax](https://mermaid.js.org/syntax/entityRelationshipDiagram.html)

---

## License

This database schema is intended for educational and commercial use.

---

## Contributing

Suggestions for improvements are welcome! Consider:

- Additional indexes for specific query patterns
- Audit trail enhancements
- Geolocation/spatial features
- Advanced reporting views
- Data archival strategies

---

## Support

For questions or issues with the schema implementation, please review:

1. Inline SQL comments in `database-schema.sql`
2. Production recommendations section (end of SQL file)
3. This README's troubleshooting section

---

**Last Updated:** November 14, 2025  
**Schema Version:** 1.0  
**Database:** MySQL 8.0+  
**Tables:** 26 | **Relationships:** 39 | **Indexes:** 50+
