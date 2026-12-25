README

# Global Shipment Freight & Delivery Performance Analysis (SQL)

## Overview
Analysis of global health-sector shipment records using SQLite and DB Browser for SQLite.
Goal: compare freight cost across shipment modes, countries, and Incoterms, and surface data-quality issues.

## Data Source
Public supply chain shipment dataset (CSV, ~10,000 rows) covering shipment mode, country,
vendor Incoterm, weight, freight cost, and delivery dates.

## Data Notes
- The CSV was imported with generic column names (`field1`–`field35`) due to a header/BOM
  encoding issue. Column mapping: field6 = Country, field9 = Vendor INCO Term,
  field10 = Shipment Mode, field30 = Weight (kg), field31 = Freight Cost (USD).
- `Freight Cost (USD)` contains text values ("Freight Included in Commodity Cost",
  "Invoiced Separately", "See ASN-...") — filtered out before casting to numeric.
- `Weight (Kilograms)` contains text values ("Weight Captured Separately", "See ASN-...") —
  filtered out before casting to numeric.
- One row contains the header text "Shipment Mode" as a data value; a BLOB value appears in
  the Country field. Both are documented as source data-quality issues.

## Queries
1. Average freight cost by shipment mode
2. Shipment count by shipment mode
3. Top 10 countries by average freight cost
4. Average cost per kg by shipment mode
5. Shipment count and average cost by Incoterm

## Key Findings

**Query 1 — Average freight cost by shipment mode**
- Air Charter: $6,951 (highest)
- Ocean: $6,877
- Truck: $6,523
- Air: $1,980
- N/A: $1,835
- Air Charter and Ocean carry the highest average freight cost per shipment; Air is
  significantly lower, consistent with smaller shipment sizes.

**Query 2 — Shipment count by shipment mode**
- Air: 6,113 (61% of shipments)
- Truck: 2,830
- Air Charter: 650
- Ocean: 371
- N/A: 360
- Air is the dominant mode by volume; Ocean and Air Charter are used for a small share of
  high-cost shipments.

**Query 3 — Top 10 countries by average freight cost**
- Zambia: $6,911
- Mozambique: $6,441
- South Africa: $6,020
- Zimbabwe: $5,173
- Nigeria: $4,617
- Malawi: $4,084
- Cameroon: $3,917
- Tanzania: $3,373
- Ghana: $2,841
- BLOB: $2,789 (data-quality artifact)

**Query 4 — Average line item value by shipment mode**
- [paste your result rows here]
- Note: the original plan was cost per kg, but the Weight (Kilograms) field contains
  text values ("Weight Captured Separately", "See ASN-...") for a large share of rows,
  making cost-per-kg unreliable. Line item value (numeric, clean) was used instead
  as a proxy for shipment value by mode. Documented as a data-quality limitation.


**Query 5 — Shipment count and average cost by Incoterm**
- N/A – From RDC: 3,352 shipments, $4,271
- EXW: 2,178 shipments, $2,219
- FCA: 355 shipments, $2,074
- DDP: 296 shipments, $5,737
- CIP: 182 shipments, $1,299
- DDU: 3 shipments, $132
- DAP: 3 shipments, $69
- CIF: 2 shipments, $257
- EXW and FCA dominate among named Incoterms (buyer arranges freight); DDP has the
  highest average cost, consistent with the seller bearing delivery and duties.

## Tools
SQLite, DB Browser for SQLite

## Files
- `queries.sql` — all 5 queries
- `README.md` — this file