USE `board_games_shop`;

-- Лабораторна робота №4. Завдання 2: збережена процедура
-- Додає нову настільну гру до таблиці Products з перевіркою вхідних даних.
-- Скрипт виконується повністю (Alt+X), щоб DBeaver коректно обробив DELIMITER.
DROP PROCEDURE IF EXISTS `sp_AddNewProduct`;

DELIMITER //
CREATE PROCEDURE `sp_AddNewProduct`(
    IN p_name           VARCHAR(255),
    IN p_description    TEXT,
    IN p_price          DECIMAL(10,2),
    IN p_stock_quantity INT,
    IN p_category_id    INT
)
BEGIN
    -- Перевірки (рівень підвищеної складності)
    IF p_name IS NULL OR TRIM(p_name) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Назва товару не може бути порожньою';
    END IF;
    IF p_price IS NULL OR p_price <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ціна має бути більшою за нуль';
    END IF;
    IF p_stock_quantity IS NULL OR p_stock_quantity < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Кількість не може бути від''ємною';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM `Categories` WHERE `id` = p_category_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Категорії з таким id не існує';
    END IF;
    IF EXISTS (SELECT 1 FROM `Products` WHERE `name` = p_name) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Товар з такою назвою вже існує';
    END IF;

    -- Основна дія: додавання товару
    INSERT INTO `Products` (`name`, `description`, `price`, `stock_quantity`, `category_id`)
    VALUES (p_name, p_description, p_price, p_stock_quantity, p_category_id);
END //
DELIMITER ;
