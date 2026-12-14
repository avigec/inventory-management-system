-- Run in MySQL Workbench (DELIMITER is a client command, not valid via Python).
USE inventory_project;

-- ---------- Add a new product (fixed) ----------
DROP PROCEDURE IF EXISTS AddNewProductManualID;
DELIMITER $$
CREATE PROCEDURE AddNewProductManualID(
    IN p_name VARCHAR(255), IN p_category VARCHAR(100), IN p_price DECIMAL(10,2),
    IN p_stock INT, IN p_reorder INT, IN p_supplier INT)
BEGIN
    DECLARE new_prod_id INT;
    DECLARE new_shipment_id INT;
    DECLARE new_entry_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN ROLLBACK; RESIGNAL; END;

    START TRANSACTION;
    SELECT COALESCE(MAX(product_id), 0) + 1 INTO new_prod_id FROM products;
    INSERT INTO products (product_id, product_name, category, price, stock_quantity, reorder_level, supplier_id)
    VALUES (new_prod_id, p_name, p_category, p_price, p_stock, p_reorder, p_supplier);

    SELECT COALESCE(MAX(shipment_id), 0) + 1 INTO new_shipment_id FROM shipments;
    INSERT INTO shipments (shipment_id, product_id, supplier_id, quantity_received, shipment_date)
    VALUES (new_shipment_id, new_prod_id, p_supplier, p_stock, CURDATE());

    -- FIX: original passed p_supplier as change_quantity and p_stock as change_type.
    SELECT COALESCE(MAX(entry_id), 0) + 1 INTO new_entry_id FROM stock_entries;
    INSERT INTO stock_entries (entry_id, product_id, change_quantity, change_type, entry_date)
    VALUES (new_entry_id, new_prod_id, p_stock, 'Restock', CURDATE());
    COMMIT;
END $$
DELIMITER ;

-- ---------- Product history view ----------
CREATE OR REPLACE VIEW product_inventory_history AS
SELECT pih.product_id, pih.record_type, pih.record_date, pih.quantity, pih.change_type, pr.supplier_id
FROM (
    SELECT product_id, 'Shipment' AS record_type, shipment_date AS record_date,
           quantity_received AS quantity, NULL AS change_type
    FROM shipments
    UNION ALL
    SELECT product_id, 'Stock Entry', entry_date, change_quantity, change_type
    FROM stock_entries
) pih
JOIN products pr ON pr.product_id = pih.product_id;

-- ---------- Receive a reorder (fixed) ----------
DROP PROCEDURE IF EXISTS MarkReorderAsReceived;
DELIMITER $$
CREATE PROCEDURE MarkReorderAsReceived(IN in_reorder_id INT)
BEGIN
    DECLARE prod_id INT; DECLARE qty INT; DECLARE sup_id INT; DECLARE cur_status VARCHAR(20);
    DECLARE new_shipment_id INT; DECLARE new_entry_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN ROLLBACK; RESIGNAL; END;

    START TRANSACTION;
    SELECT product_id, reorder_quantity, status INTO prod_id, qty, cur_status
    FROM reorders WHERE reorder_id = in_reorder_id FOR UPDATE;

    -- FIX: prevent receiving the same order twice (would double the stock)
    IF cur_status <> 'Ordered' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Reorder is not in Ordered status';
    END IF;

    SELECT supplier_id INTO sup_id FROM products WHERE product_id = prod_id;
    UPDATE reorders SET status = 'Received' WHERE reorder_id = in_reorder_id;
    UPDATE products SET stock_quantity = stock_quantity + qty WHERE product_id = prod_id;

    SELECT COALESCE(MAX(shipment_id), 0) + 1 INTO new_shipment_id FROM shipments;
    INSERT INTO shipments (shipment_id, product_id, supplier_id, quantity_received, shipment_date)
    VALUES (new_shipment_id, prod_id, sup_id, qty, CURDATE());

    SELECT COALESCE(MAX(entry_id), 0) + 1 INTO new_entry_id FROM stock_entries;
    INSERT INTO stock_entries (entry_id, product_id, change_quantity, change_type, entry_date)
    VALUES (new_entry_id, prod_id, qty, 'Restock', CURDATE());
    COMMIT;
END $$
DELIMITER ;
