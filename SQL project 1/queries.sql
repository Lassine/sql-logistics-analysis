-- Query 1: Average freight cost by shipment mode
SELECT "field10" AS shipment_mode,
       COUNT(*) AS shipments,
       ROUND(AVG(CAST("field31" AS REAL)), 2) AS avg_freight_cost
FROM "Raw_Data"
WHERE "field31" IS NOT NULL
  AND "field31" NOT LIKE '%Included%'
  AND "field31" NOT LIKE '%Invoiced%'
  AND "field31" NOT LIKE '%See%'
  AND CAST("field31" AS REAL) > 0
GROUP BY "field10"
ORDER BY avg_freight_cost DESC;

-- Query 2: Shipment count by shipment mode
SELECT "field10" AS shipment_mode,
       COUNT(*) AS shipments
FROM "Raw_Data"
WHERE "field10" IS NOT NULL
GROUP BY "field10"
ORDER BY shipments DESC;

-- Query 3: Top 10 countries by average freight cost
SELECT "field6" AS country,
       COUNT(*) AS shipments,
       ROUND(AVG(CAST("field31" AS REAL)), 2) AS avg_cost
FROM "Raw_Data"
WHERE "field31" IS NOT NULL
  AND "field31" NOT LIKE '%Included%'
  AND "field31" NOT LIKE '%Invoiced%'
  AND "field31" NOT LIKE '%See%'
  AND CAST("field31" AS REAL) > 0
GROUP BY "field6"
ORDER BY avg_cost DESC
LIMIT 10;

-- Query 4: Average line item value by shipment mode (replaces cost-per-kg)
SELECT "field10" AS shipment_mode,
       COUNT(*) AS shipments,
       ROUND(AVG(CAST("field27" AS REAL)), 2) AS avg_line_item_value
FROM "Raw_Data"
WHERE "field27" IS NOT NULL
  AND "field27" GLOB '*[0-9]*'
  AND CAST("field27" AS REAL) > 0
GROUP BY "field10"
ORDER BY avg_line_item_value DESC;

-- Query 5: Shipment count and average freight cost by Incoterm
SELECT "field9" AS inco_term,
       COUNT(*) AS shipments,
       ROUND(AVG(CAST("field31" AS REAL)), 2) AS avg_cost
FROM "Raw_Data"
WHERE "field31" IS NOT NULL
  AND "field31" NOT LIKE '%Included%'
  AND "field31" NOT LIKE '%Invoiced%'
  AND "field31" NOT LIKE '%See%'
  AND CAST("field31" AS REAL) > 0
GROUP BY "field9"
ORDER BY shipments DESC;