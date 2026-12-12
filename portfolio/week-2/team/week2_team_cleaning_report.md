## Week 2 team data cleaning summary report

**Dataset:** UrbanStyle.ltd (`sales`, `customers`, `products`)

## Domain findings
* **Sales (Card A):** `15,234` rows → `10,118` unique invoices (`5,116` duplicates), `1,487` missing `customer_id`, `0` future dates.
* **Customers (Card B):** `564` issues (`130` duplicate emails, `380` missing emails, `54` city name variations across `12` cities).
* **Products (Card C - My Role):** `362` rows → `350` unique products (`12` duplicate product names), `0` NULLs, `0` invalid prices, `5` clean categories.
* **Cross-Validation (Card D):** `0` orphan customers, `0` orphan products, `592` dormant customers, `12` unsold products.

## Key takeaways
* **Biggest surprise:** `0` orphan records across all tables, and the `12` unsold products match the `12` duplicate product names—meaning all `350` real products actually sell, while `33.6%` of sales rows (`5,116`) are duplicates.
* **Recommendations:** Deduplicate `sales` (`5,116` rows) and `products` (`12` rows) before joining; merge `130` duplicate customer emails; enforce dropdown city validation at sign-up.
* **Missing data:** Keep `1,487` guest sales (`NULL` `customer_id`) for total revenue but exclude from customer profiling; review `592` dormant customer accounts.

Team slide link: https://docs.google.com/presentation/d/1m5M6Rkp-sO05Jfb_SESsaozxjx0ldzIcpJ0-J6d-3FM/edit?usp=sharing
