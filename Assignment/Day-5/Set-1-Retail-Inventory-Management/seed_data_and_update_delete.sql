-- 3.Inserting rows
-- 10 suppliers
insert into suppliers (supplier_id, supplier_name, supplier_phone) values
(1, 'ABC Suppliers', '9876500001'),
(2, 'XYZ Traders', '9876500002'),
(3, 'Metro Distributors', '9876500003'),
(4, 'Prime Wholesale', '9876500004'),
(5, 'NextGen Supplies', '9876500005'),
(6, 'Global Goods', '9876500006'),
(7, 'Apex Components', '9876500007'),
(8, 'Reliable Retail Supply', '9876500008'),
(9, 'Brightline Traders', '9876500009'),
(10, 'Universal Merchants', '9876500010');


-- 10 categories
insert into categories (category_id, category_name) values
(1, 'Electronics'),
(2, 'Accessories'),
(3, 'Furniture'),
(4, 'Stationery'),
(5, 'Home Appliances'),
(6, 'Networking'),
(7, 'Storage'),
(8, 'Audio'),
(9, 'Computer Peripherals'),
(10, 'Office Equipment');


-- 10 warehouses
insert into warehouses (warehouse_id, warehouse_name) values
(1, 'Central Warehouse'),
(2, 'North Warehouse'),
(3, 'South Warehouse'),
(4, 'East Warehouse'),
(5, 'West Warehouse'),
(6, 'City Warehouse'),
(7, 'Industrial Warehouse'),
(8, 'Airport Warehouse'),
(9, 'Retail Hub Warehouse'),
(10, 'Reserve Warehouse');


-- 10 products
insert into products (sku, product_name, category_id, supplier_id) values
('P101', 'Laptop', 1, 1),
('P102', 'Wireless Mouse', 2, 1),
('P103', 'Mechanical Keyboard', 2, 2),
('P104', 'Office Chair', 3, 3),
('P105', 'Notebook Pack', 4, 4),
('P106', 'Electric Kettle', 5, 5),
('P107', 'Wi-Fi Router', 6, 6),
('P108', 'External SSD', 7, 7),
('P109', 'Bluetooth Speaker', 8, 8),
('P110', 'Legacy Webcam', 9, 9);


-- inventory details
insert into inventory (sku, warehouse_id, quantity, reorder_level) values
('P101', 1, 20, 5),
('P102', 1, 50, 10),
('P103', 2, 15, 5),
('P104', 3, 12, 3),
('P105', 4, 100, 20),
('P106', 5, 25, 5),
('P107', 6, 18, 4),
('P108', 7, 30, 8),
('P109', 8, 22, 5),
('P110', 9, 0, 2);


-- checking the row count in each table
select 'suppliers' as table_name, count(*) as row_count from suppliers
union all
select 'categories', count(*) from categories
union all
select 'warehouses', count(*) from warehouses
union all
select 'products', count(*) from products
union all
select 'inventory', count(*) from inventory;



-- 4. Update and Delete
-- A. Correct supplier phone number: view before, update, view after.
SELECT supplier_id, supplier_name, supplier_phone
FROM suppliers
WHERE supplier_id = 1;

UPDATE suppliers
SET supplier_phone = '9000012345'
WHERE supplier_id = 1;

SELECT supplier_id, supplier_name, supplier_phone
FROM suppliers
WHERE supplier_id = 1;

-- B. Remove discontinued SKU P110.
SELECT p.sku, p.product_name, i.warehouse_id, i.quantity
FROM products AS p
LEFT JOIN inventory AS i ON i.sku = p.sku
WHERE p.sku = 'P110';

-- Remove dependent inventory row first, then the product.
DELETE FROM inventory
WHERE sku = 'P110';

DELETE FROM products
WHERE sku = 'P110';

-- Confirm the SKU is gone.
SELECT * FROM products WHERE sku = 'P110';
SELECT * FROM inventory WHERE sku = 'P110';
