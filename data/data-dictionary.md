# Data Dictionary – Harbour & Co. (synthetic data)

All data is synthetic and created for portfolio purposes. Amounts are in EUR, excluding VAT.
Period: 1 Dec 2024 – 30 Nov 2026. "Year 1" = Dec 2024–Nov 2025, "Year 2" = Dec 2025–Nov 2026.
The data is a transaction extract, so totals are not meant to match a full-scale retailer.

## stores.csv (9 rows: 8 physical stores + online shop)
| Column | Description |
|---|---|
| store_id | Primary key (9 = Online Shop) |
| store_name | Store name |
| city, region | Location |
| channel | Store or Online |
| opened_year | Year the store opened |
| employees | Headcount |
| floor_area_sqm | Shop floor area (0 for online) |

## products.csv (120 rows)
| Column | Description |
|---|---|
| product_id | Primary key |
| product_name | Product name |
| category, subcategory | Product hierarchy |
| supplier | Supplier name |
| unit_cost | Cost per unit |
| list_price | Full price per unit |
| season | Core, AW or SS |

## sales.csv (one row per order line)
| Column | Description |
|---|---|
| sale_id | Order-line ID |
| order_id | Order ID (one order can have several lines) |
| sale_date | Date of sale |
| store_id | Foreign key to stores |
| product_id | Foreign key to products |
| quantity | Units sold |
| list_price | Full price at time of sale |
| discount_pct | Markdown applied (0 to 0.70) |
| net_unit_price | Price actually paid per unit |

## returns.csv (one row per returned order line)
| Column | Description |
|---|---|
| return_id | Primary key |
| sale_id | Foreign key to sales |
| return_date | Date returned |
| quantity_returned | Units returned |
| return_reason | Reason given by customer |
| refund_amount | Amount refunded |
| restocked | Y = back in stock, N = written off |
| return_handling_cost | Cost of processing the return |

## inventory.csv (month-end snapshot by store and category)
| Column | Description |
|---|---|
| snapshot_date | Month-end date |
| store_id | Foreign key to stores |
| category | Product category |
| units_on_hand | Units in stock |
| stock_value_at_cost | Units on hand x average unit cost |
| weeks_of_cover | Stock divided by weekly sales rate |

## Suggested metric definitions
- Gross sales = quantity x net_unit_price
- Markdown value = (list_price - net_unit_price) x quantity
- Net revenue = gross sales - refunds
- Gross margin = net revenue - cost of goods sold (add back cost of restocked returns)
- Contribution = gross margin - return_handling_cost
- Return rate = units returned / units sold
