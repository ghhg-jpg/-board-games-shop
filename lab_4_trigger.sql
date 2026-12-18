USE `board_games_shop`;

-- Лабораторна робота №4. Завдання 3: тригер
-- Крок 1. Одноразова зміна схеми: стовпець updated_at (IF NOT EXISTS
-- не дозволяє додати його вдруге; наявні записи зберігаються).
ALTER TABLE `Products`
    ADD COLUMN IF NOT EXISTS `updated_at` TIMESTAMP NULL DEFAULT NULL AFTER `category_id`;

-- Крок 2. Тригер BEFORE UPDATE: перевіряє дані та ставить час зміни.
DROP TRIGGER IF EXISTS `trg_Products_BeforeUpdate`;

DELIMITER //
CREATE TRIGGER `trg_Products_BeforeUpdate`
BEFORE UPDATE ON `Products`
FOR EACH ROW
BEGIN
    IF NEW.`price` <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ціна має бути більшою за нуль';
    END IF;
    IF NEW.`stock_quantity` < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Кількість не може бути від''ємною';
    END IF;
    SET NEW.`updated_at` = NOW();
END //
DELIMITER ;
