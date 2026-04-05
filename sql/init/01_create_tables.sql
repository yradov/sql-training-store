-- ============================================================
-- Создание таблиц БД store
-- ============================================================

CREATE TABLE product (
    id         SERIAL PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    price      NUMERIC(10,2) NOT NULL,
    type       VARCHAR(20)  NOT NULL CHECK (type IN ('laptop', 'printer')),
    created_at TIMESTAMP    NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP    NOT NULL DEFAULT NOW()
);

-- Характеристики ноутбуков.
-- Поля cpu и screen_inch допускают NULL (данные могут быть неизвестны).
CREATE TABLE laptop (
    id          SERIAL PRIMARY KEY,
    product_id  INT          NOT NULL REFERENCES product(id),
    brand       VARCHAR(50),
    model       VARCHAR(100),
    ram_gb      INT,
    storage_gb  INT,
    cpu         VARCHAR(100),   -- может быть NULL
    screen_inch NUMERIC(4,1),   -- может быть NULL
    created_at  TIMESTAMP    NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMP    NOT NULL DEFAULT NOW()
);

-- Характеристики принтеров.
-- Поля color и ppm допускают NULL (данные могут быть неизвестны).
CREATE TABLE printer (
    id         SERIAL PRIMARY KEY,
    product_id INT         NOT NULL REFERENCES product(id),
    brand      VARCHAR(50),
    model      VARCHAR(100),
    type       VARCHAR(20) CHECK (type IN ('inkjet', 'laser', 'dot-matrix')),
    color      BOOLEAN,        -- может быть NULL
    ppm        INT,            -- pages per minute, может быть NULL
    created_at TIMESTAMP   NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP   NOT NULL DEFAULT NOW()
);
