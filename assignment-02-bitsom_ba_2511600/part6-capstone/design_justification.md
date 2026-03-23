## Storage Systems

The system uses multiple storage solutions based on different requirements. A relational database (OLTP) is used to store structured hospital data such as patient records, treatments, and billing information. A data lake is used to store raw data including ICU device streams and historical logs. A data warehouse is used for reporting and analytics such as monthly hospital reports. Additionally, a vector database is used to enable natural language search for doctors, allowing them to query patient history using plain English.

## OLTP vs OLAP Boundary

The OLTP system includes the hospital database where real-time transactions such as patient admissions, treatments, and updates are stored. This system is optimized for fast inserts and updates. The OLAP system begins at the data warehouse layer, where cleaned and transformed data is used for reporting and analysis. ETL processes move data from OLTP systems into the OLAP system. This separation ensures that operational workloads do not impact analytical performance.

## Trade-offs

One major trade-off in this design is between real-time processing and system complexity. Supporting real-time ICU monitoring requires streaming systems, which increases architectural complexity. To mitigate this, a hybrid approach is used where only critical real-time data (ICU vitals) is streamed, while other data is processed in batches. This reduces system complexity while still supporting important real-time use cases. Additionally, scalable tools like Kafka and cloud-based services can help manage the complexity efficiently.