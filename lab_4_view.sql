USE `board_games_shop`;

-- Лабораторна робота №4. Завдання 1: представлення (VIEW)
-- Детальний звіт про продажі: замовлення, клієнт, товар, кількість і ціна.
CREATE OR REPLACE VIEW `v_Detailed_Orders` AS
SELECT o.`id`                AS `order_id`,
       o.`status`            AS `order_status`,
       o.`created_at`        AS `order_date`,
       u.`name`              AS `customer_name`,
       u.`email`             AS `customer_email`,
       p.`name`              AS `product_name`,
       p.`price`             AS `product_price`,
       oi.`quantity`         AS `quantity`,
       oi.`price_at_purchase` AS `price_at_purchase`
FROM `Orders` AS o
INNER JOIN `Users` AS u        ON o.`user_id` = u.`id`
INNER JOIN `Order_Items` AS oi ON oi.`order_id` = o.`id`
INNER JOIN `Products` AS p     ON oi.`product_id` = p.`id`;
