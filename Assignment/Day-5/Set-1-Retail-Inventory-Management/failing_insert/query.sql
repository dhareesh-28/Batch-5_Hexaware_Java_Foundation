-- Duplicate key.
INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('P101', 'Duplicate Laptop', 1, 1);

-- Missing parent.
INSERT INTO products (sku, product_name, category_id, supplier_id)
VALUES ('P999', 'Orphan Product', 999, 1);

-- Negative quantity.
INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level)
VALUES ('P101', 1, -5, 5);

-- NULL in mandatory supplier_name violates NOT NULL.
INSERT INTO suppliers (supplier_name, supplier_phone)
VALUES (NULL, '9876599999');
