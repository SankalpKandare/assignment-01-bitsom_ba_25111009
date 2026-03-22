# Capstone Architecture Design — Part 6

## Storage Systems

The hospital network has four goals, each requiring a different storage system:

**Goal 1 — Predict patient readmission risk:** Historical treatment data (diagnoses, procedures, lab results) is structured and relational. This is stored in a **PostgreSQL OLTP database** during active patient care. For model training, cleaned historical data is moved to an **analytical data warehouse (e.g., Amazon Redshift or BigQuery)** where the ML team runs feature engineering pipelines. The trained model is served via a REST API endpoint.

**Goal 2 — Doctors querying patient history in plain English:** This requires a **Vector Database (e.g., pgvector or Pinecone)**. Patient notes, discharge summaries, and clinical records are chunked and embedded using a medical-domain language model. When a doctor asks "Has this patient had a cardiac event before?", the query is embedded and matched against stored vectors to retrieve the most relevant records semantically — regardless of how the original notes were worded.

**Goal 3 — Monthly management reports:** This is a classic OLAP workload. Cleaned, aggregated data from the OLTP system is loaded into a **Data Warehouse** via a nightly ETL pipeline. Dashboard tools (e.g., Metabase or Tableau) connect directly to the warehouse to generate bed occupancy, cost, and department-level reports.

**Goal 4 — Real-time ICU vitals streaming:** ICU devices emit continuous time-series data (heart rate, oxygen levels, blood pressure). This is ingested via **Apache Kafka** and stored in a **time-series database (e.g., InfluxDB or TimescaleDB)**, which is optimized for high-frequency writes and time-window queries. Alerts are triggered when vitals cross thresholds.


## OLTP vs OLAP Boundary

The **OLTP boundary** ends at the point of data generation and active clinical use. The PostgreSQL database handles patient admissions, doctor updates, medication orders, and ICU readings in real time — short, frequent, row-level transactions with strict ACID requirements. Every write reflects a real-world clinical event.

The **OLAP boundary begins** at the ETL layer. A nightly (or hourly) pipeline extracts data from PostgreSQL, applies transformations (cleaning, joining, aggregating), and loads it into the Data Warehouse. From this point, the data is read-only and optimized for analytical queries — columnar storage, pre-aggregated fact tables, and star schema design. Management reports, ML training data, and trend analysis all happen on the OLAP side.

The vector database sits at the boundary — it is populated from OLTP records but serves a specialized semantic retrieval workload that belongs to the AI layer rather than either traditional system.



## Trade-offs

**Trade-off identified: Data Duplication and Synchronization Lag**

This architecture stores data in multiple systems — PostgreSQL, Data Warehouse, Vector DB, InfluxDB — which means patient information is duplicated across stores. The primary risk is that the Data Warehouse and Vector DB may lag behind the OLTP system by hours (depending on ETL frequency). A doctor using the vector search tool shortly after a new diagnosis is entered may not see that record yet, as the embedding pipeline has not run.

**Mitigation strategy:** Implement a Change Data Capture (CDC) pipeline using a tool like Debezium that streams row-level changes from PostgreSQL in near real-time to both the Data Warehouse and the embedding pipeline. This reduces the synchronization lag from hours to seconds. For critical clinical records, a flag can be set to trigger immediate embedding on insert, ensuring the vector database is updated for high-priority entries without waiting for the batch pipeline.
