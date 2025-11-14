CREATE OR REPLACE FUNCTION check_stock(p_pid INT, p_qty INT)
RETURNS TEXT AS $$
DECLARE
    current_quantity INT;
BEGIN
    SELECT quantity INTO current_quantity
    FROM inventory
    WHERE product_id = p_pid;

    IF current_quantity IS NULL THEN
        RAISE EXCEPTION 'Không tìm thấy sản phẩm với ID %', p_pid;
    END IF;

    IF current_quantity < p_qty THEN
        RAISE EXCEPTION 'Không đủ hàng trong kho';
    END IF;

    RETURN 'Có đủ hàng';
END;
$$ LANGUAGE plpgsql;

-- 4. Gọi Procedure với các trường hợp
-- a. Một sản phẩm có đủ hàng
SELECT check_stock(1, 20); 

-- b. Một sản phẩm không đủ hàng
SELECT check_stock(3, 10);

-- c. Sản phẩm không tồn tại
SELECT check_stock(999, 1);
