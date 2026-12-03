TASK 3 Foundational queries 



(a) It shows sku_id, sku_name, category, unit_price_inr and lead_time_days who has category of Pooja & Decor
SELECT * FROM skus where category = 'Pooja & Decor';



(b) It shows every category name.(Sweets & Mithai , Dry Fruit & Gifting , Snacks & Beverages, Pooja & Decor)  

SELECT DISTINCT category from skus;


(c)  It shows 3 sku_id, sku_name, category, unit_price_inr and lead_time_days who has highest price among all categories.

SELECT * from skus ORDER by unit_price_inr DESC LIMIT 3;



(d)  It shows sku_id, sku_name, category, unit_price_inr and lead_time_days who is in category of Sweets & Mithai and Pooja & Decor

SELECT * from skus where category in ('Sweets & Mithai' , 'Pooja & Decor');



(e)  It shows sku_id, sku_name, category, unit_price_inr and lead_time_days which  unit price is between 100 and 300

select * from skus where unit_price_inr BETWEEN 100 and 300;



(f)  It shows sku_id, sku_name, category, unit_price_inr and lead_time_days where sku_name contains "Box"

select * from skus where sku_name like '%Box%';



(g) It shows sku_id, sku_name, category, unit_price_inr and lead_time_days who has category of Pooja nd Decor

SELECT * from skus where lead_time_days Is NULL;



(h) It shows sku_name, unit_price_inr with a temporary column name "tax_amount"

SELECT sku_name,unit_price_inr,ROUND(unit_price_inr * 0.18,2)as tax_amount from skus;