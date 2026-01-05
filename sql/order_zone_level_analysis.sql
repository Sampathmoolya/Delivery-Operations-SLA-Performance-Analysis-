-- #Orders / Zone analysis
SELECT * FROM orders;

-- 1. Avg delivery time by zone
SELECT zone_name, ROUND(AVG(total_delivery_min):: numeric, 2) AS avg_del_min  --because round only does for nume
from orders
GROUP BY zone_name;

-- 2. SLA breach% by zone
SELECT
zone_name,
ROUND(AVG(
    CASE 
        WHEN sla_breach = TRUE THEN 1 
           ELSE 0 
        END
    ) * 100 , 2)AS sla_breach_percent
FROM orders
GROUP BY zone_name;

--3.Peak vs non-peak by zone for avg delivery_time and sla_breach
SELECT zone_name,
is_peak AS peak_flag,
ROUND(AVG(total_delivery_min):: numeric, 2) AS avg_del_min,
ROUND(AVG(
    CASE 
        WHEN sla_breach = TRUE THEN 1 
           ELSE 0 
        END
    ) * 100 , 2)AS sla_breach_percent


FROM orders
GROUP BY (zone_name, is_peak)
ORDER BY zone_name;

--4. Worst zones ranking
WITH worst_zone AS(
	SELECT zone_name,
		ROUND(AVG(
		    CASE 
		        WHEN sla_breach = TRUE THEN 1 
		           ELSE 0 
		        END
		    ) * 100 , 2)AS sla_breach_percent
	FROM orders
	GROUP BY zone_name
	)
	
SELECT zone_name, sla_breach_percent, DENSE_RANK() OVER(ORDER BY sla_breach_percent DESC) AS worse_zone_rank
FROM worst_zone ;


--5. Hourly trend (sanity check)
SELECT 
order_hour, 
ROUND(AVG(total_delivery_min::NUMERIC ),2) AS avg_delivery_min

FROM orders
GROUP BY order_hour
ORDER BY order_hour ASC;
