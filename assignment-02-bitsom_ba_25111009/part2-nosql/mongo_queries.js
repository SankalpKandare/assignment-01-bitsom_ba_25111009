// ============================================================
// mongo_queries.js
// Part 2.2 — MongoDB Operations
// Run in MongoDB Shell: mongosh or MongoDB Compass Shell
// ============================================================

// Connect to database
use ecommerce_db;

// OP1: insertMany() — insert all 3 documents from sample_documents.json
db.products.insertMany([
  {
    "_id": "PROD_ELEC_001",
    "category": "Electronics",
    "name": "Samsung 65-inch 4K Smart TV",
    "brand": "Samsung",
    "sku": "SAM-TV-65-4K",
    "price": 75000,
    "currency": "INR",
    "in_stock": true,
    "stock_quantity": 12,
    "specifications": {
      "screen_size_inches": 65,
      "resolution": "3840x2160",
      "panel_type": "QLED",
      "refresh_rate_hz": 120,
      "smart_tv": true,
      "os": "Tizen",
      "hdmi_ports": 4,
      "usb_ports": 2,
      "voltage": "220V",
      "power_consumption_watts": 150
    },
    "warranty": {
      "duration_years": 2,
      "type": "Manufacturer",
      "on_site_support": true
    },
    "tags": ["4K", "smart-tv", "QLED", "samsung"],
    "ratings": { "average": 4.5, "total_reviews": 238 },
    "added_on": "2023-06-15"
  },
  {
    "_id": "PROD_CLOTH_001",
    "category": "Clothing",
    "name": "Men's Slim Fit Denim Jeans",
    "brand": "Levi's",
    "sku": "LEV-JEAN-32-BLUE",
    "price": 2499,
    "currency": "INR",
    "in_stock": true,
    "stock_quantity": 85,
    "specifications": {
      "gender": "Men",
      "fit": "Slim Fit",
      "fabric": "100% Cotton Denim",
      "wash_type": "Dark Wash"
    },
    "sizes_available": ["28", "30", "32", "34", "36", "38"],
    "colors_available": ["Dark Blue", "Black", "Grey"],
    "care_instructions": [
      "Machine wash cold",
      "Do not bleach",
      "Tumble dry low",
      "Iron on low heat"
    ],
    "ratings": { "average": 4.2, "total_reviews": 512 },
    "added_on": "2023-03-10"
  },
  {
    "_id": "PROD_GROC_001",
    "category": "Groceries",
    "name": "Aashirvaad Whole Wheat Atta 10kg",
    "brand": "Aashirvaad",
    "sku": "AASH-ATTA-10KG",
    "price": 420,
    "currency": "INR",
    "in_stock": true,
    "stock_quantity": 200,
    "specifications": {
      "weight_kg": 10,
      "type": "Whole Wheat",
      "form": "Flour"
    },
    "nutritional_info": {
      "per_100g": {
        "calories_kcal": 341,
        "protein_g": 12.0,
        "carbohydrates_g": 69.4,
        "dietary_fiber_g": 11.5,
        "fat_g": 1.7,
        "sodium_mg": 2
      }
    },
    "allergens": ["Wheat", "Gluten"],
    "certifications": ["FSSAI", "ISO 22000"],
    "storage_instructions": "Store in a cool, dry place away from direct sunlight",
    "manufactured_date": "2024-11-01",
    "expiry_date": "2025-10-31",
    "country_of_origin": "India",
    "ratings": { "average": 4.6, "total_reviews": 1843 },
    "added_on": "2024-11-05"
  }
]);

// OP2: find() — retrieve all Electronics products with price > 20000
db.products.find(
  {
    category: "Electronics",
    price: { $gt: 20000 }
  },
  {
    name: 1,
    price: 1,
    brand: 1,
    category: 1
  }
);

// OP3: find() — retrieve all Groceries expiring before 2025-01-01
db.products.find(
  {
    category: "Groceries",
    expiry_date: { $lt: "2025-01-01" }
  },
  {
    name: 1,
    expiry_date: 1,
    brand: 1
  }
);

// OP4: updateOne() — add a "discount_percent" field to a specific product
db.products.updateOne(
  { _id: "PROD_ELEC_001" },
  {
    $set: {
      discount_percent: 10,
      discounted_price: 67500
    }
  }
);

// OP5: createIndex() — create an index on category field and explain why
// Reason: The 'category' field is used frequently in find() queries to filter
// products by type (Electronics, Clothing, Groceries). Without an index,
// MongoDB performs a full collection scan (O(n)) for every such query.
// An index on 'category' reduces lookup time to O(log n), which becomes
// critical as the product catalog grows to millions of documents.
db.products.createIndex(
  { category: 1 },
  { name: "idx_category", background: true }
);

// Verify the index was created
db.products.getIndexes();
