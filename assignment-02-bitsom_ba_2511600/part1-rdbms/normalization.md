## Anomaly Analysis

### Insert Anomaly
In the orders_flat.csv dataset, we cannot insert a new product unless there is an associated order. For example, a new product cannot be added independently without creating an order record.

### Update Anomaly
Customer details such as city are repeated across multiple rows. If a customer's city needs to be updated (e.g., from Mumbai to Pune), it must be updated in all rows, which can lead to inconsistency.

### Delete Anomaly
If a customer has only one order and that order is deleted, all information about the customer is lost, leading to data loss.


## Normalization Justification

Normalization improves data consistency by removing redundancy in the dataset. In the flat file, customer and product details are repeated multiple times, which can lead to update anomalies and inconsistencies. By separating the data into tables such as Customers, Products, Orders, and Order Details, each piece of information is stored only once.

This structure ensures that updates are made in a single place and prevents data loss when deleting records. Although storing everything in one table may seem simpler, it becomes inefficient and error-prone as the data grows. Therefore, normalization is essential for maintaining data integrity and improving database performance.