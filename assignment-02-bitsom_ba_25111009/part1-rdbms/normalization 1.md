# Normalization Analysis

## Anomaly Analysis

I opened the `orders_flat.csv` file and looked through the data. I found the following anomalies:


### Insert Anomaly

In this flat file, all product details like product_id, product_name, category and unit_price are stored inside order rows. So if I want to add a new product (for example a "Stapler" with product_id P009) to the system, I cannot do it unless I also create an order for it. There is no separate place to just store product information. This is an insert anomaly because I am forced to add unrelated data just to insert one thing.

**Columns affected:** `product_id`, `product_name`, `category`, `unit_price`


### Update Anomaly

I noticed that sales rep SR01 (Deepak Joshi) appears in many rows. His office address is repeated in every row where he handled an order. I also noticed the address is not even consistent — in some rows it says "Nariman Point" and in other rows it says "Nariman Pt". This means if his address ever changes, someone would have to update it in every single row. If they miss even one row the data becomes wrong. This is an update anomaly.

**Columns affected:** `sales_rep_id`, `sales_rep_name`, `sales_rep_email`, `office_address`



### Delete Anomaly

Customer C008 (Kavya Rao from Hyderabad) only has a few orders in the file. If those orders get deleted for any reason (like they were cancelled or returned), all information about Kavya Rao also gets deleted. Her name, email and city — everything is gone. There is no separate customer table to keep her record safe. This is a delete anomaly.

**Columns affected:** `customer_id`, `customer_name`, `customer_email`, `customer_city`


## Normalization Justification

My manager says keeping everything in one table is simpler and normalization is over-engineering. I do not agree with this.

Looking at the actual data in `orders_flat.csv`, I can already see problems even though the file only has 186 rows. For example, sales rep SR01 Deepak Joshi has his office address written slightly differently in different rows. One row says "Nariman Point" and another says "Nariman Pt". This kind of inconsistency already happened in a small 186 row file. Imagine what would happen with 1 million rows.

Another problem is product pricing. The unit price of "Pen Set" (P007) is stored in every order row that has that product. If the price changes from 250 to 300 rupees, someone has to update every single row that has P007. If they miss even one row, the data is wrong.

Also if a customer has only one order and that order is deleted, the customer's information is also gone. This should not happen. Customer data and order data are two different things and should be stored separately.

Normalization solves all these problems. By separating customers, products, sales reps and orders into different tables, each piece of information is stored only once. Updates are easy, deletions are safe and inserting new data does not require creating fake records.

So I think normalization is not over-engineering. It is the right way to design a database, especially when the data will keep growing over time.
