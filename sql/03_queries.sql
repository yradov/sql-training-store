-- ============================================================
-- 03_queries.sql  |  ОТВЕТЫ К ЗАДАНИЯМ
-- База данных: store
-- ============================================================


-- ========================
-- РАЗДЕЛ 1: Базовые SELECT
-- ========================

-- Задание 1. Все товары
SELECT id, name, price, type FROM product;

-- Задание 2. Все товары, отсортированные по цене (по возрастанию)
SELECT id, name, price, type FROM product ORDER BY price ASC;

-- Задание 3. Только 3 самых дешевых товара
SELECT id, name, price, type FROM product ORDER BY price ASC LIMIT 3;

-- Задание 4. Только ноутбуки из таблицы product
SELECT id, name, price FROM product WHERE type = 'laptop';

-- Задание 5. Товары с ценой выше 40000
SELECT id, name, price, type FROM product WHERE price > 40000;


-- ===============================
-- РАЗДЕЛ 2: WHERE с условиями
-- ===============================

-- Задание 6. Товары с ценой от 10000 до 50000 включительно
SELECT id, name, price FROM product WHERE price BETWEEN 10000 AND 50000;

-- Задание 7. Ноутбуки дороже 50000 ИЛИ принтеры дешевле 10000
SELECT id, name, price, type
FROM product
WHERE (type = 'laptop'  AND price > 50000)
   OR (type = 'printer' AND price < 10000);

-- Задание 8. Товары, в названии которых есть 'HP'
SELECT id, name, price FROM product WHERE name LIKE '%HP%';


-- ========================
-- РАЗДЕЛ 3: JOIN
-- ========================

-- Задание 9. INNER JOIN: ноутбуки с характеристиками
-- Вернет 5 строк — MSI Modern 14 (product_id=6) не попадёт, т.к. нет записи в laptop
SELECT p.id, p.name, p.price, l.brand, l.ram_gb, l.storage_gb, l.cpu, l.screen_inch
FROM product p
INNER JOIN laptop l ON p.id = l.product_id;

-- Задание 10. LEFT JOIN: все ноутбуки из product, даже без характеристик
-- Вернет 6 строк — для MSI Modern 14 поля из laptop будут NULL
SELECT p.id, p.name, p.price, l.brand, l.ram_gb, l.cpu
FROM product p
LEFT JOIN laptop l ON p.id = l.product_id
WHERE p.type = 'laptop';

-- Задание 11. INNER JOIN: принтеры с характеристиками
-- Вернет 3 строки — Brother HL-1110 (product_id=10) не попадёт
SELECT p.id, p.name, p.price, pr.brand, pr.type AS printer_type, pr.color, pr.ppm
FROM product p
INNER JOIN printer pr ON p.id = pr.product_id;

-- Задание 12. LEFT JOIN: все принтеры из product, даже без характеристик
-- Вернет 4 строки — для Brother HL-1110 поля из printer будут NULL
SELECT p.id, p.name, p.price, pr.brand, pr.type AS printer_type, pr.color, pr.ppm
FROM product p
LEFT JOIN printer pr ON p.id = pr.product_id
WHERE p.type = 'printer';

-- Задание 13а. INNER JOIN — количество ноутбуков С характеристиками
SELECT COUNT(*) AS inner_count
FROM product p
INNER JOIN laptop l ON p.id = l.product_id
WHERE p.type = 'laptop';
-- Результат: 5

-- Задание 13б. LEFT JOIN — количество ВСЕХ ноутбуков в product
SELECT COUNT(*) AS left_count
FROM product p
LEFT JOIN laptop l ON p.id = l.product_id
WHERE p.type = 'laptop';
-- Результат: 6


-- =========================
-- РАЗДЕЛ 4: Работа с NULL
-- =========================

-- Задание 14. Ноутбуки без записи в таблице laptop (нет характеристик)
SELECT p.id, p.name, p.price
FROM product p
LEFT JOIN laptop l ON p.id = l.product_id
WHERE p.type = 'laptop' AND l.id IS NULL;
-- Результат: Laptop MSI Modern 14

-- Задание 15. Ноутбуки с незаполненным процессором
SELECT p.name, l.brand, l.model, l.cpu
FROM product p
JOIN laptop l ON p.id = l.product_id
WHERE l.cpu IS NULL;
-- Результат: HP Pavilion

-- Задание 16. Заменить NULL на текст 'Не указан' через COALESCE
SELECT p.name,
       l.brand,
       l.model,
       COALESCE(l.cpu, 'Не указан')              AS cpu,
       COALESCE(l.screen_inch::TEXT, 'Не указан') AS screen_inch
FROM product p
JOIN laptop l ON p.id = l.product_id;

-- Задание 17. Принтеры с незаполненным color ИЛИ незаполненным ppm
SELECT p.name, pr.brand, pr.color, pr.ppm
FROM product p
JOIN printer pr ON p.id = pr.product_id
WHERE pr.color IS NULL OR pr.ppm IS NULL;
-- Результат: Canon PIXMA (ppm=NULL), Epson L3150 (color=NULL)


-- ================================
-- РАЗДЕЛ 5: Агрегатные функции
-- ================================

-- Задание 18. Общее количество товаров
SELECT COUNT(*) AS total_products FROM product;
-- Результат: 10

-- Задание 19. Количество товаров по каждому типу
SELECT type, COUNT(*) AS count
FROM product
GROUP BY type;

-- Задание 20. Сумма, средняя, минимальная и максимальная цена всех товаров
SELECT
    SUM(price)  AS total_sum,
    ROUND(AVG(price), 2) AS avg_price,
    MIN(price)  AS min_price,
    MAX(price)  AS max_price
FROM product;

-- Задание 21. Средняя цена по типу товара
SELECT type, ROUND(AVG(price), 2) AS avg_price
FROM product
GROUP BY type;

-- Задание 22. Средний, максимальный, минимальный RAM у ноутбуков
-- AVG автоматически игнорирует NULL значения
SELECT
    ROUND(AVG(ram_gb), 1) AS avg_ram,
    MAX(ram_gb)           AS max_ram,
    MIN(ram_gb)           AS min_ram
FROM laptop;

-- Задание 23. Количество ноутбуков по объему RAM
SELECT ram_gb, COUNT(*) AS count
FROM laptop
GROUP BY ram_gb
ORDER BY ram_gb;


-- ================================
-- РАЗДЕЛ 6: GROUP BY / HAVING
-- ================================

-- Задание 24. Типы товаров со средней ценой выше 20000
SELECT type, ROUND(AVG(price), 2) AS avg_price
FROM product
GROUP BY type
HAVING AVG(price) > 20000;

-- Задание 25. Бренды ноутбуков, встречающиеся более одного раза
SELECT brand, COUNT(*) AS count
FROM laptop
GROUP BY brand
HAVING COUNT(*) > 1;
-- Подсказка: в текущих данных нет таких брендов — запрос вернет 0 строк.
-- Это тоже учебный момент: пустой результат — не ошибка!


-- ============================
-- РАЗДЕЛ 7: Подзапросы
-- ============================

-- Задание 26. Товары дороже средней цены
SELECT id, name, price, type
FROM product
WHERE price > (SELECT AVG(price) FROM product)
ORDER BY price;

-- Задание 27. Самый дорогой ноутбук
SELECT p.name, p.price, l.brand, l.cpu
FROM product p
JOIN laptop l ON p.id = l.product_id
WHERE p.price = (SELECT MAX(price) FROM product WHERE type = 'laptop');
-- Результат: Apple MacBook Air M2

-- Задание 28. Ноутбуки с RAM выше среднего
SELECT p.name, l.ram_gb, l.brand
FROM product p
JOIN laptop l ON p.id = l.product_id
WHERE l.ram_gb > (SELECT AVG(ram_gb) FROM laptop);


-- ==============================
-- РАЗДЕЛ 8: UPDATE и DELETE
-- ==============================

-- Задание 29. Повысить цену всех принтеров на 5%
UPDATE product
SET price      = ROUND(price * 1.05, 2),
    updated_at = NOW()
WHERE type = 'printer';

-- Проверка:
SELECT id, name, price FROM product WHERE type = 'printer';

-- Задание 30. Заполнить cpu для HP Pavilion (product_id=3)
UPDATE laptop
SET cpu        = 'Intel Core i5-1235U',
    updated_at = NOW()
WHERE product_id = 3;

-- Проверка:
SELECT p.name, l.cpu
FROM product p
JOIN laptop l ON p.id = l.product_id
WHERE p.id = 3;

-- Задание 31. Найти и удалить ноутбук без характеристик
-- Шаг 1: найти (что будем удалять)
SELECT p.id, p.name
FROM product p
LEFT JOIN laptop l ON p.id = l.product_id
WHERE p.type = 'laptop' AND l.id IS NULL;

-- Шаг 2: удалить
DELETE FROM product WHERE id = 6;
-- Результат: Laptop MSI Modern 14 удалён
