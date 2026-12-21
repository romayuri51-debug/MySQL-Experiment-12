USE library_lab;

DROP PROCEDURE IF EXISTS e12_book_cursor;

DELIMITER //

CREATE PROCEDURE e12_book_cursor()
BEGIN
    DECLARE done BOOLEAN DEFAULT FALSE;
    DECLARE v_stock INT;
    DECLARE v_titles INT DEFAULT 0;
    DECLARE v_total_stock INT DEFAULT 0;

    DECLARE book_cursor CURSOR FOR
        SELECT stock FROM books;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    OPEN book_cursor;

    read_books: LOOP
        FETCH book_cursor INTO v_stock;

        IF done THEN
            LEAVE read_books;
        END IF;

        SET v_titles = v_titles + 1;
        SET v_total_stock = v_total_stock + v_stock;
    END LOOP;

    CLOSE book_cursor;

    SELECT v_titles AS total_titles,
           v_total_stock AS total_copies;
END //

DELIMITER ;
