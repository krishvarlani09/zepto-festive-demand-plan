TASK 4 Aggregation and Joins


(a) INNER JOIN of weekly_sales and skus

select s.category,SUM(ws.units_sold) as total_units,
SUM(ws.stockout_days)as total_stockout_days from skus s inner join weekly_sales ws
on ws.sku_id = s.sku_id
group by s.category having sum(ws.units_sold)> 300000 ;


(b) LEFT JOIN of weekly_sales and skus

select s.sku_id,s.sku_name,s.category,count(ws.week_no)as sku_weeks from skus s
left join weekly_sales ws on s.sku_id = ws.sku_id
group by s.sku_id order by sku_weeks asc;



(c) Stock-out incidence by season using Two CTEs and INNER JOIN

WITH total_weeks AS (
    SELECT
        cw.season,
        COUNT(*) AS total_sku_weeks
    FROM weekly_sales ws
    INNER JOIN calendar_weeks cw
        ON ws.week_no = cw.week_no
    GROUP BY cw.season
),
affected_weeks AS (
    SELECT
        cw.season,
        COUNT(*) AS affected_sku_weeks
    FROM weekly_sales ws
    INNER JOIN calendar_weeks cw
        ON ws.week_no = cw.week_no
    WHERE ws.stockout_days > 0
    GROUP BY cw.season
)
SELECT
    t.season,
    t.total_sku_weeks,
    a.affected_sku_weeks,
    ROUND(a.affected_sku_weeks * 100.0 / t.total_sku_weeks, 2)
        AS incidence_pct
FROM total_weeks t
INNER JOIN affected_weeks a
    ON t.season = a.season
ORDER BY incidence_pct DESC;