// OP1: insertMany() — insert all 3 documents
db.products.insertMany([
  {
    product_id: 101,
    name: "Laptop",
    category: "Electronics",
    price: 55000
  },
  {
    product_id: 102,
    name: "T-Shirt",
    category: "Clothing",
    price: 999
  },
  {
    product_id: 103,
    name: "Milk",
    category: "Groceries",
    price: 60,
    expiry_date: ISODate("2025-01-01")
  }
]);

// OP2: find() — retrieve Electronics products with price > 20000
db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});

// OP3: find() — groceries expiring before 2025-01-01
db.products.find({
  category: "Groceries",
  expiry_date: { $lt: ISODate("2025-01-01") }
});

// OP4: updateOne() — add discount_percent
db.products.updateOne(
  { product_id: 101 },
  { $set: { discount_percent: 10 } }
);

// OP5: createIndex() — index on category
db.products.createIndex({ category: 1 });

// Index improves query performance for frequent category-based searches