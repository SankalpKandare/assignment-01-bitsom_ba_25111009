# Data Lake Architecture — Part 5

## Architecture Recommendation

For a fast-growing food delivery startup collecting GPS location logs, customer text reviews, payment transactions, and restaurant menu images, I would recommend a **Data Lakehouse** architecture. Here are three specific reasons:

### Reason 1 — Variety of Data Formats Requires Lake Flexibility
The startup collects fundamentally different types of data: structured (payment transactions), semi-structured (GPS logs, text reviews in JSON), and unstructured (restaurant menu images). A traditional **Data Warehouse** cannot natively store unstructured data like images or raw JSON logs — it requires all data to conform to a predefined schema before ingestion. A pure **Data Lake** can store everything in raw form, but it lacks the query performance and ACID guarantees needed for reporting. A **Data Lakehouse** (e.g., using Delta Lake or Apache Iceberg on top of object storage) gives the flexibility of a lake with the schema enforcement and transactional reliability of a warehouse.

### Reason 2 — Mixed Workloads: Real-Time Ingestion + Analytical Queries
GPS logs arrive in real time at high velocity, while management dashboards need historical aggregations like "average delivery time by city last month." A Data Lakehouse supports both streaming ingestion (via tools like Apache Spark Structured Streaming or Kafka) and batch analytical queries in the same storage layer. A Data Warehouse alone struggles with the high-velocity, high-volume raw ingestion; a pure Data Lake alone lacks the performance layer for fast BI queries.

### Reason 3 — Cost-Effective Scalability for Explosive Growth
GPS data alone from thousands of active drivers generates billions of rows per month. Object storage (S3, GCS, Azure Blob) used in a Data Lakehouse is significantly cheaper than proprietary Data Warehouse storage (e.g., Snowflake or Redshift) at this scale. The startup can store all raw data cheaply, then build curated, optimized layers on top only for the data that needs fast access — a tiered approach that balances cost and performance as the company scales.
