#Checking if data is importted or not
import os

print(os.path.exists("zepto_festive.db"))




#TASK 1
import sqlite3

def fetch_rows(sql):
    conn = sqlite3.connect("zepto_festive.db")
    conn.row_factory = sqlite3.Row
    rows = [dict(r) for r in conn.execute(sql).fetchall()]
    conn.close()
    return rows





#TASK 2
rows = fetch_rows("""
SELECT w.week_no, w.sku_id, s.category,
       w.units_sold, w.stockout_days, c.season
FROM weekly_sales w
JOIN skus s ON w.sku_id = s.sku_id
JOIN calendar_weeks c ON w.week_no = c.week_no
""")

print("Total rows loaded:", len(rows))





#TASK 3
def clean_values(rows, sku_id, first_week, last_week):
    values = []
    for row in rows:
        if (row["sku_id"] == sku_id
            and first_week <= row["week_no"] <= last_week
            and row["stockout_days"] == 0):
            values.append(row["units_sold"])
    return values


def mean_of(values):
    if len(values) == 0:
        return 0
    return sum(values) / len(values)





#TASK 4
sku_ids = []
sku_categories = {}

for row in rows:
    if row["sku_id"] not in sku_ids:
        sku_ids.append(row["sku_id"])
    sku_categories[row["sku_id"]] = row["category"]

    sql_rows = fetch_rows("""
SELECT sku_id, ROUND(AVG(units_sold), 2) AS b
FROM weekly_sales
WHERE week_no BETWEEN 77 AND 88
AND stockout_days = 0
GROUP BY sku_id
""")

sql_baselines = {}

for row in sql_rows:
    sql_baselines[row["sku_id"]] = row["b"]
failures = 0
baseline_results = {}

for sku_id in sku_ids:
    values = clean_values(rows, sku_id, 77, 88)
    py_baseline = round(mean_of(values), 2)
    sql_baseline = sql_baselines[sku_id]

    if py_baseline != sql_baseline:
        status = "MISMATCH"
        failures += 1
    else:
        status = "OK"

    baseline_results[sku_id] = {
        "clean_weeks": len(values),
        "baseline": py_baseline,
        "sql": sql_baseline,
        "status": status
    }

    print(
        f"SKU {sku_id} | "
        f"clean weeks {len(values)} | "
        f"baseline {py_baseline} | "
        f"SQL {sql_baseline} | {status}"
    )

print("Baseline failures:", failures)






#TASK 5
season_counts = {}

for row in rows:
    season = row["season"]

    if season not in season_counts:
        season_counts[season] = {
            "total": 0,
            "affected": 0
        }

    season_counts[season]["total"] += 1

    if row["stockout_days"] > 0:
        season_counts[season]["affected"] += 1

        expected_incidence = {
    "Festive": 22.5,
    "Regular": 6.01
}

season_results = {}

for season, counts in season_counts.items():
    incidence_pct = round(
        counts["affected"] * 100.0 / counts["total"], 2
    )

    if incidence_pct != expected_incidence[season]:
        failures += 1
        status = "MISMATCH"
    else:
        status = "OK"

    season_results[season] = incidence_pct

    print(
        f"{season} | stock-out incidence "
        f"{incidence_pct}% | {status}"
    )





#TASK 6
category_uplifts = {}

for sku_id in sku_ids:
    pre_values = clean_values(rows, sku_id, 25, 36)
    festive_values = clean_values(rows, sku_id, 37, 40)

    if len(pre_values) > 0 and len(festive_values) > 0:
        pre_mean = mean_of(pre_values)
        festive_mean = mean_of(festive_values)

        sku_uplift = festive_mean / pre_mean

        category = sku_categories[sku_id]

        if category not in category_uplifts:
            category_uplifts[category] = []

        category_uplifts[category].append(sku_uplift)


        python_uplifts = {}

for category, values in category_uplifts.items():
    python_uplifts[category] = mean_of(values)

    sql_uplift_rows = fetch_rows("""
WITH bp AS (
    SELECT sku_id, AVG(units_sold) AS a
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
    AND stockout_days = 0
    GROUP BY sku_id
),
fp AS (
    SELECT sku_id, AVG(units_sold) AS a
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
    AND stockout_days = 0
    GROUP BY sku_id
)
SELECT s.category, AVG(fp.a / bp.a) AS u
FROM skus s
JOIN bp ON s.sku_id = bp.sku_id
JOIN fp ON s.sku_id = fp.sku_id
GROUP BY s.category
""")

sql_uplifts = {}

for row in sql_uplift_rows:
      sql_uplifts[row["category"]] = row["u"]

for category in python_uplifts:
    py_value = python_uplifts[category]
    sql_value = sql_uplifts[category]

    if abs(py_value - sql_value) >= 0.0001:
        failures += 1
        status = "MISMATCH"
    else:
        status = "OK"

    print(
        f"{category} | uplift "
        f"{py_value:.4f} | SQL {sql_value:.4f} | {status}"
    )






#TASK 7

lines = []

for sku_id in sku_ids:
    result = baseline_results[sku_id]

    lines.append(
        f"SKU {sku_id} | clean weeks {result['clean_weeks']} | "
        f"baseline {result['baseline']} | SQL {result['sql']} | "
        f"{result['status']}"
    )
for category in python_uplifts:
    py_value = python_uplifts[category]
    sql_value = sql_uplifts[category]

    if abs(py_value - sql_value) < 0.0001:
        status = "OK"
    else:
        status = "MISMATCH"

    lines.append(
        f"{category} | uplift {py_value:.4f} | "
        f"SQL {sql_value:.4f} | {status}"
    )
for season, incidence in season_results.items():
    lines.append(
        f"{season} | stock-out incidence {incidence}%"
    )

if failures == 0:
    lines.append("ALL CHECKS PASSED")
else:
    lines.append(f"CHECKS FAILED: {failures}")

print("\n".join(lines))
