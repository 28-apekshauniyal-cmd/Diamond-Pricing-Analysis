-- 1. All records sample
SELECT * FROM diamonds LIMIT 5;

-- 2. Price filter
SELECT diamond_id, carat, price FROM diamonds WHERE price > 10000 ORDER BY price DESC LIMIT 10;

-- 3. AND OR BETWEEN
SELECT diamond_id,carat,price FROM diamonds WHERE carat BETWEEN 1 AND 2 AND (price < 3000 OR price > 12000) LIMIT 10;

-- 4. IN and LIKE
SELECT * FROM cut_lookup WHERE cut IN ('Ideal','Premium') OR cut LIKE 'G%';

-- 5. NULL check
SELECT COUNT(*) AS missing_price FROM diamonds WHERE price IS NULL;

-- 6. Aggregate
SELECT COUNT(*) AS total, SUM(price) AS total_listed_value, AVG(price) AS avg_price, MIN(price) AS min_price, MAX(price) AS max_price FROM diamonds;

-- 7. Group by and having
SELECT color,COUNT(*) AS n,AVG(price) AS avg_price FROM diamonds GROUP BY color HAVING COUNT(*) > 1000 ORDER BY avg_price DESC;

-- 8. Inner join
SELECT c.cut, COUNT(*) AS n, ROUND(AVG(d.price),2) AS avg_price FROM diamonds d INNER JOIN cut_lookup c ON d.cut_id=c.cut_id GROUP BY c.cut ORDER BY avg_price DESC;

-- 9. Left join
SELECT c.cut,COUNT(d.diamond_id) AS n FROM cut_lookup c LEFT JOIN diamonds d ON c.cut_id=d.cut_id GROUP BY c.cut;

-- 10. Carat segment
SELECT CASE WHEN carat < 1 THEN 'Under 1' WHEN carat < 2 THEN '1 to under 2' ELSE '2 and above' END AS segment, COUNT(*) AS n, ROUND(AVG(price),2) AS avg_price FROM diamonds GROUP BY segment;

-- 11. Subquery
SELECT diamond_id,price FROM diamonds WHERE price > (SELECT AVG(price) FROM diamonds) ORDER BY price DESC LIMIT 10;

-- 12. Foreign key check
PRAGMA foreign_key_check;