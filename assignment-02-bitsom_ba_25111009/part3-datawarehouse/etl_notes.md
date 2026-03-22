# ETL Notes — Part 3 Data Warehouse

## ETL Decisions

### Decision 1 — Standardizing Inconsistent Date Formats

**Problem:**
The `date` column in `retail_transactions.csv` contains dates in at least three different formats:
- `29/08/2023` (DD/MM/YYYY)
- `12-12-2023` (DD-MM-YYYY)
- `2023-02-05` (YYYY-MM-DD / ISO format)

This inconsistency means the column cannot be directly cast to a DATE type in SQL. Queries that filter or sort by date would produce incorrect or failed results.

**Resolution:**
During the ETL process, all date values were normalized to the ISO 8601 standard format `YYYY-MM-DD` before loading into `dim_date`. A Python pre-processing step using `pd.to_datetime()` with `dayfirst=True` was applied to detect and convert all three formats uniformly. Only the standardized ISO date was loaded into the warehouse.



### Decision 2 — Standardizing Category Casing

**Problem:**
The `category` column contains the same category in multiple capitalizations:
- `electronics` (all lowercase)
- `Electronics` (title case)
- `Groceries` vs `Grocery` (different words entirely)

This means a `GROUP BY category` query would treat "electronics" and "Electronics" as two different categories, splitting revenue figures incorrectly across the reports.

**Resolution:**
All category values were converted to title case using `.str.title()` in Python during transformation. Additionally, `Groceries` and `Grocery` were unified to `Grocery` as the canonical form. The cleaned category was stored in `dim_product`. This ensures all aggregations group correctly.



### Decision 3 — Handling NULL Store Cities

**Problem:**
The `store_city` column in `retail_transactions.csv` contains 19 NULL values. These rows have a valid `store_name` but a missing city. Loading NULLs into `dim_store` would create duplicate store records (one with the city, one without) and break city-level reporting.

**Resolution:**
A lookup map was created from known store name → city pairs (derived from non-null rows): `Chennai Anna → Chennai`, `Delhi South → Delhi`, `Bangalore MG → Bangalore`, `Pune FC Road → Pune`, `Mumbai Central → Mumbai`. This map was used to backfill all NULL `store_city` values before loading into `dim_store`. The dimension table was then deduplicated so each store appears exactly once.
