USE `board_games_shop`;

-- Тести лабораторної роботи №4. Виконувати по одному запиту (Ctrl+Enter).
-- УВАГА: CALL виконується один раз - повторний виклик відхилить дублікат Wingspan.

-- 1. Представлення (очікується 13 рядків)
SELECT * FROM v_Detailed_Orders;

-- 2. Процедура: додавання нової гри
CALL sp_AddNewProduct('Wingspan', 'Стратегічна гра про птахів, 1-5 гравців.', 2100.00, 10, 1);

-- 3. Стан ДО оновлення (id = 12, updated_at = NULL)
SELECT id, name, price, stock_quantity, category_id, updated_at
FROM Products WHERE name = 'Wingspan';

-- 4. Оновлення, яке активує тригер
UPDATE Products SET stock_quantity = 11 WHERE name = 'Wingspan';

-- 5. Стан ПІСЛЯ оновлення (stock = 11, updated_at заповнено)
SELECT id, name, price, stock_quantity, category_id, updated_at
FROM Products WHERE name = 'Wingspan';

-- 6. Повернення початкового значення
UPDATE Products SET stock_quantity = 10 WHERE name = 'Wingspan';

-- 7. Перевірка валідації (кожен запит має завершитись помилкою 45000)
-- CALL sp_AddNewProduct('Wingspan', 'дубль', 100, 1, 1);
-- UPDATE Products SET price = 0 WHERE name = 'Wingspan';
