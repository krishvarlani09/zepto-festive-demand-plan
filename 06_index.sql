TASK 8 Index

Before creating index, when we use "EXPLAIN query plan select * from weekly_sales where sku_id = 13;" it gives us one row containing four column with value which is id = 2, parent = 0, notused = 216 and detail = SCAN weekly_sales , which means it's scan the table.


After creating index, when we use "EXPLAIN query plan select * from weekly_sales where sku_id = 13;" it give us one row containing four column with value which is id = 3, parent = 0, notused = 62 and detail = SEARCH weekly_sales USING INDEX idx_ws_sku (sku_id=?) , which means it use the index to search the sku_id value.
