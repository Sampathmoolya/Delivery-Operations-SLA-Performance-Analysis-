-- #Store-level analysis-

-- 1.Avg delivery time by store
SELECT store_id, 
ROUND(AVG(total_delivery_min :: NUMERIC), 2) AS avg_delivery_min
FROM orders
GROUP BY store_id
ORDER BY avg_delivery_min DESC;

-- 2.SLA breach % by store
SELECT store_id,
ROUND(AVG(CASE
	WHEN sla_breach = True then 1
	ELSE 0
	END )*100,2) AS sla_breach_percentage
FROM orders
GROUP BY store_id
ORDER BY sla_breach_percentage DESC;

-- 3. Peak vs non-peak by store
SELECT store_id,
is_peak AS peak_flag,
ROUND(AVG(CASE
	WHEN sla_breach = True then 1
	ELSE 0
	END )*100,2) AS sla_breach_percentage,

ROUND(AVG(total_delivery_min :: NUMERIC), 2) AS avg_delivery_min

FROM orders
GROUP BY store_id, is_peak
ORDER BY sla_breach_percentage;

-- 4. Worst stores ranking
WITH worst_store AS(
SELECT ROUND(AVG(total_delivery_min:: NUMERIC), 2) as avg_del_min,
store_id,
ROUND(AVG(CASE
	WHEN sla_breach = true then 1
	ELSE 0
		END )*100, 2) AS sla_breach_per
FROM orders
GROUP BY store_id
)

SELECT store_id,
avg_del_min,
sla_breach_per,
DENSE_RANK() OVER(ORDER BY sla_breach_per DESC) as worst_store_rank
FROM worst_store;

--5. Store × Zone interaction 
SELECT 
store_id,
zone_name,
ROUND(AVG(total_delivery_min:: NUMERIC), 2) as avg_del_min,
ROUND(AVG(CASE
	WHEN sla_breach = true then 1
	ELSE 0
		END )*100, 2) AS sla_breach_per
FROM orders
GROUP BY store_id, zone_name
ORDER BY store_id ASC, zone_name;

