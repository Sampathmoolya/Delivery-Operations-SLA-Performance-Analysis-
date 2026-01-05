-- #Rider-level queries
-- 1. Avg delivery time by rider
SELECT 
rider_id,
ROUND(AVG(total_delivery_min:: NUMERIC), 2) as avg_del_min
FROM orders
GROUP BY rider_id
ORDER BY avg_del_min DESC;

-- 2. SLA breach % by rider
SELECT rider_id,
ROUND(AVG(CASE
	WHEN sla_breach = True then 1
	ELSE 0
	END )*100,2) AS sla_breach_percentage
FROM orders
GROUP BY rider_id
ORDER BY sla_breach_percentage DESC;


-- 3. Peak vs non-peak by rider
SELECT rider_id,
is_peak AS peak_flag,
ROUND(AVG(CASE
	WHEN sla_breach = True then 1
	ELSE 0
	END )*100,2) AS sla_breach_percentage,

ROUND(AVG(total_delivery_min :: NUMERIC), 2) AS avg_delivery_min

FROM orders
GROUP BY rider_id, is_peak
ORDER BY sla_breach_percentage DESC;

-- 4. Worst riders ranking
WITH worst_rider AS(
SELECT ROUND(AVG(total_delivery_min:: NUMERIC), 2) as avg_del_min,
rider_id,
ROUND(AVG(CASE
	WHEN sla_breach = true then 1
	ELSE 0
		END )*100, 2) AS sla_breach_per
FROM orders
GROUP BY rider_id

)SELECT rider_id,
avg_del_min,
sla_breach_per,
DENSE_RANK() OVER(ORDER BY sla_breach_per DESC) as worst_rider_rank
FROM worst_rider;

-- 5. Rider speed vs delivery performance
SELECT 
r.rider_id, r.avg_speed_kmph, 
ROUND(AVG(o.total_delivery_min:: NUMERIC), 2) as avg_del_min,
ROUND(AVG(CASE
	WHEN o.sla_breach = true then 1
	ELSE 0
		END )*100, 2) AS sla_breach_per
FROM riders r 
JOIN orders o ON r.rider_id =  o.rider_id
GROUP BY r.rider_id, r.avg_speed_kmph
ORDER BY sla_breach_per DESC;
