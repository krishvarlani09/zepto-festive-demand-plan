TASK 5 Ranking and Window Function

(a) Focus List of top 2skus in each category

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
        sku_name,
        category,
        total_units,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_units DESC
        ) AS category_rank
    FROM sku_totals
)
SELECT
    sku_id,
    sku_name,
    category,
    total_units,
    category_rank
FROM ranked_skus
WHERE category_rank <= 2
ORDER BY category, category_rank;





(b)Running Total of unit which is = 49937

 WITH weekly_totals AS (
    SELECT
        ws.week_no,
        SUM(ws.units_sold) AS units
    FROM weekly_sales ws
    INNER JOIN skus s
        ON ws.sku_id = s.sku_id
    WHERE s.category = 'Sweets & Mithai'
      AND ws.week_no BETWEEN 33 AND 40
    GROUP BY ws.week_no
)
SELECT
    week_no,
    units,
    SUM(units) OVER (
        ORDER BY week_no
    ) AS running_units
FROM weekly_totals
ORDER BY week_no;
