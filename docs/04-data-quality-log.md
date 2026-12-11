# Data Quality Log

| # | Check | Issue found | Count | Action |
|---|---|---|---|---|
| 1 | Duplicate sale_id | Same sale appears twice | ___ | Remove extra copies |
| 2 | NULL discount_pct | Missing discount | ___ | Recalculate from list and net price |
| 3 | Negative quantity | Quantity below zero | ___ | Exclude from sales |
| 4 | Orphan product_id | Product not in products table | ___ | Exclude, note revenue affected |
| 5 | Category names | Inconsistent spelling | ___ variants | Standardise |
| 6 | Cost above price | Likely typo in unit_cost | ___ | Flag for review |
| 7 | Return before sale | Return date earlier than sale | ___ | Flag or exclude |
| 8 | Over-refund | Refund larger than paid | ___ | Flag as leakage |
