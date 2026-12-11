-- 1. Duplicate sales rows (same sale_id more than once)
SELECT COUNT(*) AS duplicated_ids
FROM (SELECT sale_id FROM sales GROUP BY sale_id HAVING COUNT(*) > 1) d;

-- 2. Missing discount values
SELECT COUNT(*) AS null_discounts FROM sales WHERE discount_pct IS NULL;

-- 3. Negative quantities
SELECT COUNT(*) AS negative_qty FROM sales WHERE quantity < 0;

-- 4. Sales with a product that does not exist
SELECT COUNT(*) AS orphan_sales
FROM sales s
LEFT JOIN products p ON s.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 5. Inconsistent category names (look for near-duplicates)
SELECT category, COUNT(*) AS products
FROM products
GROUP BY category
ORDER BY category;

-- 6. Cost higher than list price
SELECT product_id, product_name, unit_cost, list_price
FROM products
WHERE unit_cost > list_price;

-- 7. Returns dated before the sale
SELECT COUNT(DISTINCT r.return_id) AS return_before_sale
FROM `returns` r
JOIN sales s ON r.sale_id = s.sale_id
WHERE STR_TO_DATE(r.return_date, '%Y-%m-%d') < STR_TO_DATE(s.sale_date, '%Y-%m-%d');

-- 8. Refunds larger than what the customer paid
SELECT COUNT(DISTINCT r.return_id) AS over_refunds
FROM `returns` r
JOIN sales s ON r.sale_id = s.sale_id
WHERE r.refund_amount > s.net_unit_price * r.quantity_returned * 1.05;
