-- Subquery: Agents with total sales above company average
SELECT agent_id, SUM(sale_amount) AS total_sales
FROM sales
GROUP BY agent_id
HAVING SUM(sale_amount) > (SELECT AVG(total_sales) FROM (
    SELECT SUM(sale_amount) AS total_sales FROM sales GROUP BY agent_id
) AS avg_sales);

-- CASE to categorize property type
SELECT property_id, 
       CASE 
         WHEN property_type IN ('House', 'Apartment') THEN 'Residential'
         WHEN property_type IN ('Shop', 'Warehouse') THEN 'Commercial'
         ELSE 'Other'
       END AS category
FROM properties;

-- UNION ALL: sold vs listed
SELECT property_id, 'Sold' AS status FROM sales
UNION ALL
SELECT property_id, 'Listed' FROM properties
WHERE property_id NOT IN (SELECT property_id FROM sales);

-- Correlated subquery: highest sale per agent
SELECT s.agent_id, s.property_id, s.sale_amount
FROM sales s
WHERE s.sale_amount = (
    SELECT MAX(s2.sale_amount) FROM sales s2 WHERE s2.agent_id = s.agent_id
);

-- Agent sales by city
SELECT a.agent_id, p.city, SUM(s.sale_amount) AS total_sales
FROM agents a
JOIN sales s ON a.agent_id = s.agent_id
JOIN properties p ON s.property_id = p.property_id
GROUP BY a.agent_id, p.city;

-- DATEDIFF: time between listing and sale
SELECT p.property_id, DATEDIFF(s.sale_date, p.listing_date) AS days_on_market
FROM properties p
JOIN sales s ON p.property_id = s.property_id;
