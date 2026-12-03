Task 6 Plan table and exports


(a) SKU Plan Calculate baseline, festive uplift and planned weekly units

WITH pre_festive_baseline AS (
    SELECT
        sku_id,
        AVG(units_sold) AS pre_festive_units
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
      AND stockout_days = 0
    GROUP BY sku_id
),

festive_baseline AS (
    SELECT
        sku_id,
        AVG(units_sold) AS festive_units
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
      AND stockout_days = 0
    GROUP BY sku_id
),

sku_uplift AS (
    SELECT
        f.sku_id,
        f.festive_units / p.pre_festive_units AS uplift
    FROM festive_baseline f
    INNER JOIN pre_festive_baseline p
        ON f.sku_id = p.sku_id
),

category_uplift AS (
    SELECT
        s.category,
        AVG(u.uplift) AS category_uplift
    FROM sku_uplift u
    INNER JOIN skus s
        ON u.sku_id = s.sku_id
    GROUP BY s.category
),

current_baseline AS (
    SELECT
        sku_id,
        COUNT(*) AS clean_weeks,
        AVG(units_sold) AS baseline_units
    FROM weekly_sales
    WHERE week_no BETWEEN 77 AND 88
      AND stockout_days = 0
    GROUP BY sku_id
)

SELECT
    s.sku_id,
    s.sku_name,
    s.category,
    b.clean_weeks,
    ROUND(b.baseline_units, 2) AS baseline_units,
    ROUND(c.category_uplift, 4) AS category_uplift,
    ROUND(b.baseline_units * c.category_uplift, 0)
        AS planned_weekly_units,
    co.committed_weekly_units
FROM skus s
INNER JOIN current_baseline b
    ON s.sku_id = b.sku_id
INNER JOIN category_uplift c
    ON s.category = c.category
INNER JOIN committed_orders co
    ON s.sku_id = co.sku_id
ORDER BY s.sku_id;






(b) Focus Weeks Clean sales rows for the 8 Focus List SKUs in weeks 77-88


WITH sku_totals AS (
    SELECT
        s.sku_id,
        s.sku_name,
        s.category,
        SUM(ws.units_sold) AS total_units
    FROM weekly_sales ws
    INNER JOIN skus s
        ON ws.sku_id = s.sku_id
    WHERE ws.week_no BETWEEN 37 AND 40
    GROUP BY s.sku_id, s.sku_name, s.category
),

ranked_skus AS (
    SELECT
        sku_id,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_units DESC
        ) AS category_rank
    FROM sku_totals
),

focus_list AS (
    SELECT sku_id
    FROM ranked_skus
    WHERE category_rank <= 2
)

SELECT
    ws.week_no,
    ws.sku_id,
    s.sku_name,
    s.category,
    ws.units_sold
FROM weekly_sales ws
INNER JOIN skus s
    ON ws.sku_id = s.sku_id
INNER JOIN focus_list f
    ON ws.sku_id = f.sku_id
WHERE ws.week_no BETWEEN 77 AND 88
  AND ws.stockout_days = 0
ORDER BY ws.sku_id, ws.week_no;





(c) Category Uplift Using All Weeks No stockout filter is applied in this query



WITH pre_festive_all AS (
    SELECT
        sku_id,
        AVG(units_sold) AS pre_festive_units
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
    GROUP BY sku_id
),

festive_all AS (
    SELECT
        sku_id,
        AVG(units_sold) AS festive_units
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
    GROUP BY sku_id
),

sku_uplift_all AS (
    SELECT
        f.sku_id,
        f.festive_units / p.pre_festive_units AS uplift
    FROM festive_all f
    INNER JOIN pre_festive_all p
        ON f.sku_id = p.sku_id
)

SELECT
    s.category,
    ROUND(AVG(u.uplift), 4) AS category_uplift_all_weeks
FROM sku_uplift_all u
INNER JOIN skus s
    ON u.sku_id = s.sku_id
GROUP BY s.category
ORDER BY s.category;
