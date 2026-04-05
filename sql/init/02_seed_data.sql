-- ============================================================
-- Тестовые данные БД store
--
-- NULL-стратегия для учебных целей:
--   1. product id=6 (MSI Modern 14)  — нет записи в laptop  → LEFT JOIN покажет NULL
--   2. product id=10 (Brother HL-1110) — нет записи в printer → LEFT JOIN покажет NULL
--   3. laptop для HP Pavilion         — cpu = NULL (не заполнено)
--   4. laptop для Dell Inspiron       — screen_inch = NULL (не заполнено)
--   5. printer для Canon PIXMA        — ppm = NULL (не заполнено)
--   6. printer для Epson L3150        — color = NULL (не заполнено)
-- ============================================================

-- Сводная таблица товаров (6 ноутбуков + 4 принтера)
INSERT INTO product (name, price, type) VALUES
    ('Laptop ASUS VivoBook 15',      45000.00, 'laptop'),   -- id=1
    ('Laptop Lenovo IdeaPad 3',      38000.00, 'laptop'),   -- id=2
    ('Laptop HP Pavilion',           52000.00, 'laptop'),   -- id=3
    ('Laptop Apple MacBook Air M2',  95000.00, 'laptop'),   -- id=4
    ('Laptop Dell Inspiron 15',      41000.00, 'laptop'),   -- id=5
    ('Laptop MSI Modern 14',         67000.00, 'laptop'),   -- id=6  ← нет записи в laptop!
    ('Printer Canon PIXMA MG3640',    8500.00, 'printer'),  -- id=7
    ('Printer HP LaserJet Pro M15a', 12000.00, 'printer'),  -- id=8
    ('Printer Epson L3150',          11500.00, 'printer'),  -- id=9
    ('Printer Brother HL-1110',       9000.00, 'printer');  -- id=10 ← нет записи в printer!

-- Характеристики ноутбуков (нет записи для product_id=6 — намеренно)
INSERT INTO laptop (product_id, brand, model, ram_gb, storage_gb, cpu, screen_inch) VALUES
    (1, 'ASUS',   'VivoBook 15',    8,  512, 'Intel Core i5-1135G7', 15.6),
    (2, 'Lenovo', 'IdeaPad 3',      8,  256, 'AMD Ryzen 5 5500U',    15.6),
    (3, 'HP',     'Pavilion',       16, 512,  NULL,                   14.0),  -- cpu неизвестен
    (4, 'Apple',  'MacBook Air M2', 16, 512, 'Apple M2',              13.6),
    (5, 'Dell',   'Inspiron 15',     8, 512, 'Intel Core i7-1255U',   NULL);  -- screen_inch неизвестен

-- Характеристики принтеров (нет записи для product_id=10 — намеренно)
INSERT INTO printer (product_id, brand, model, type, color, ppm) VALUES
    (7, 'Canon',  'PIXMA MG3640',     'inkjet', true,  NULL),  -- ppm неизвестен
    (8, 'HP',     'LaserJet Pro M15a','laser',  false, 18),
    (9, 'Epson',  'L3150',            'inkjet',  NULL, 10);    -- color неизвестен
