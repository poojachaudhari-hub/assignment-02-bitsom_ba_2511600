## Architecture Recommendation

I recommend using a Data Lakehouse architecture for this system.

Firstly, the startup deals with multiple types of data such as GPS logs (structured), customer reviews (unstructured text), and images (unstructured media). A Data Lakehouse allows storing all these formats in a single platform while still supporting structured querying like a data warehouse.

Secondly, a Lakehouse supports both real-time analytics and batch processing. This is important for use cases like tracking deliveries using GPS data and analyzing customer reviews for sentiment, which require flexible and scalable processing.

Thirdly, it provides strong performance using engines like DuckDB, Spark, or Delta Lake while maintaining data consistency. Unlike a pure data lake, it avoids data quality issues, and unlike a traditional warehouse, it is cost-efficient and scalable.

Therefore, a Data Lakehouse is the best balance between flexibility, performance, and scalability for this use case.