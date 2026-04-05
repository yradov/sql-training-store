# SQL Training Project — store DB

Учебный проект для отработки SQL-запросов. Разворачивается в Docker за одну команду.

## Стек

- **PostgreSQL 15** — база данных
- **PgAdmin 4** — веб-интерфейс для работы с БД

## Структура БД `store`

```
product          ← сводная таблица всех товаров
├── laptop       ← характеристики ноутбуков (связь по product_id)
└── printer      ← характеристики принтеров (связь по product_id)
```

### Таблица `product`
| Колонка | Тип | Описание |
|---|---|---|
| id | SERIAL PK | первичный ключ |
| name | VARCHAR(100) | название товара |
| price | NUMERIC(10,2) | цена |
| type | VARCHAR(20) | тип: `laptop` или `printer` |
| created_at | TIMESTAMP | дата создания записи |
| updated_at | TIMESTAMP | дата последнего обновления |

### Таблица `laptop`
| Колонка | Тип | Описание |
|---|---|---|
| id | SERIAL PK | первичный ключ |
| product_id | INT FK | ссылка на product.id |
| brand | VARCHAR(50) | бренд |
| model | VARCHAR(100) | модель |
| ram_gb | INT | объем оперативной памяти |
| storage_gb | INT | объем накопителя |
| cpu | VARCHAR(100) | процессор (может быть NULL) |
| screen_inch | NUMERIC(4,1) | диагональ экрана (может быть NULL) |
| created_at | TIMESTAMP | дата создания записи |
| updated_at | TIMESTAMP | дата последнего обновления |

### Таблица `printer`
| Колонка | Тип | Описание |
|---|---|---|
| id | SERIAL PK | первичный ключ |
| product_id | INT FK | ссылка на product.id |
| brand | VARCHAR(50) | бренд |
| model | VARCHAR(100) | модель |
| type | VARCHAR(20) | тип: `inkjet`, `laser`, `dot-matrix` |
| color | BOOLEAN | цветная печать (может быть NULL) |
| ppm | INT | страниц в минуту (может быть NULL) |
| created_at | TIMESTAMP | дата создания записи |
| updated_at | TIMESTAMP | дата последнего обновления |

---

## Запуск

### Требования
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

### 1. Создать файл `.env`

```bash
cp .env.example .env
```

Отредактируйте `.env` при необходимости (или оставьте значения по умолчанию).

### 2. Запустить контейнеры

```bash
docker compose up -d
```

PostgreSQL и PgAdmin поднимутся автоматически. База данных `store` со всеми таблицами и тестовыми данными создастся при первом запуске.

### 2. Открыть PgAdmin

Перейти в браузере: **http://localhost:5050**

Данные для входа:
- Email: `admin@store.com`
- Password: `admin123`

### 3. Подключить сервер в PgAdmin

1. Правой кнопкой на **Servers** → **Register** → **Server**
2. Вкладка **General** → Name: `store` (любое имя)
3. Вкладка **Connection**:
   - Host: `postgres`
   - Port: `5432`
   - Database: `store`
   - Username: `admin`
   - Password: `admin123`
4. Нажать **Save**

### 4. Открыть Query Tool

`Servers → store → Databases → store` → правой кнопкой → **Query Tool**

Здесь можно писать и выполнять SQL-запросы.

---

## Как работать с заданиями

```
sql/
├── tasks.txt       ← задания (читать здесь, писать запросы самостоятельно)
└── 03_queries.sql  ← ответы (открывать только для проверки)
```

**Рекомендуемый порядок:**

1. Открыть `sql/tasks.txt`
2. Прочитать задание
3. Написать запрос в Query Tool в PgAdmin
4. Выполнить (`F5` или кнопка ▶)
5. Если не получается — подсмотреть ответ в `sql/03_queries.sql`

### Разделы заданий

| Раздел | Темы |
|---|---|
| 1 | Базовые SELECT, ORDER BY, LIMIT |
| 2 | WHERE, BETWEEN, LIKE, AND/OR |
| 3 | INNER JOIN, LEFT JOIN, RIGHT JOIN |
| 4 | NULL, IS NULL, IS NOT NULL, COALESCE |
| 5 | Агрегатные функции: COUNT, SUM, AVG, MIN, MAX |
| 6 | GROUP BY, HAVING |
| 7 | Подзапросы |
| 8 | UPDATE, DELETE |
| + | Дополнительные задания (CASE WHEN, UPPER, LENGTH) |

---

## Остановка и сброс

```bash
# Остановить контейнеры (данные сохраняются)
docker compose stop

# Запустить снова
docker compose start

# Удалить контейнеры И данные (полный сброс до начального состояния)
docker compose down -v
```

> После `docker compose down -v` при следующем `docker compose up -d`
> база пересоздастся заново из init-скриптов.

---

## Данные для входа (сводка)

| | |
|---|---|
| PgAdmin URL | http://localhost:5050 |
| PgAdmin email | admin@store.com |
| PgAdmin password | admin123 |
| DB host (внутри Docker) | postgres |
| DB host (снаружи, напр. DBeaver) | localhost |
| DB port | 5432 |
| DB name | store |
| DB user | admin |
| DB password | admin123 |
