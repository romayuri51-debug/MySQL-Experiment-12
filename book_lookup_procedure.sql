USE library_lab;

DROP PROCEDURE IF EXISTS e12_book_lookup;

DELIMITER //

CREATE PROCEDURE e12_book_lookup(IN p_book_id INT)
BEGIN
    DECLARE v_title VARCHAR(100);
    DECLARE v_price DECIMAL(8,2);
    DECLARE v_stock INT;
    DECLARE v_found BOOLEAN DEFAULT TRUE;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_found = FALSE;

    SELECT title, price, stock
    INTO v_title, v_price, v_stock
    FROM books
    WHERE book_id = p_book_id;

    IF v_found THEN
        SELECT p_book_id AS book_id,
               v_title AS title,
               v_price AS price,
               v_stock AS stock;
    ELSE
        SELECT p_book_id AS book_id,
               'Book not found' AS message;
    END IF;
END //

DELIMITER ;
