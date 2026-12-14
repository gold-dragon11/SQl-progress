-- CS50 SQL, Problem Set 0: Cyberchase (серії мультсеріалу). SQLite.
-- Таблиця episodes: id, season, episode_in_season, title, topic, air_date (YYYY-MM-DD), production_code.
-- Дати зберігаються текстом у форматі ISO, тому працюють порівняння < і BETWEEN.

-- 1. Назви всіх серій першого сезону
SELECT "title"
FROM "episodes"
WHERE "season" = 1;

-- 2. Номер сезону і назва першої серії кожного сезону
SELECT "season", "title"
FROM "episodes"
WHERE "episode_in_season" = 1;

-- 3. Production code серії "Hackerized!"
SELECT "production_code"
FROM "episodes"
WHERE "title" = 'Hackerized!';

-- 4. Назви серій, у яких не вказана тема
SELECT "title"
FROM "episodes"
WHERE "topic" IS NULL;

-- 5. Назва святкової серії, що вийшла 31 грудня 2004
SELECT "title"
FROM "episodes"
WHERE "air_date" = '2004-12-31';

-- 6. Серії 6 сезону (2008), які вийшли раніше, у 2007
SELECT "title"
FROM "episodes"
WHERE "season" = 6
AND "air_date" < '2008-01-01';

-- 7. Назви й теми серій про дроби (fraction і fractions ловить один шаблон)
SELECT "title", "topic"
FROM "episodes"
WHERE "topic" LIKE '%fraction%';

-- 8. Скільки серій вийшло з 2018 по 2023 рік включно
SELECT COUNT(*)
FROM "episodes"
WHERE "air_date" BETWEEN '2018-01-01' AND '2023-12-31';

-- 9. Скільки серій вийшло з 2002 по 2007 рік включно
SELECT COUNT(*)
FROM "episodes"
WHERE "air_date" BETWEEN '2002-01-01' AND '2007-12-31';

-- 10. id, назва і production code усіх серій, за production code від найменшого
--     (production_code текстовий: для кодів однакової довжини порядок правильний)
SELECT "id", "title", "production_code"
FROM "episodes"
ORDER BY "production_code" ASC;

-- 11. Назви серій 5 сезону у зворотному алфавітному порядку
SELECT "title"
FROM "episodes"
WHERE "season" = 5
ORDER BY "title" DESC;

-- 12. Кількість унікальних назв серій
SELECT COUNT(DISTINCT "title")
FROM "episodes";

-- 13. Власне питання: серії про геометрію, що вийшли з 2010 року, за датою
SELECT "title", "air_date"
FROM "episodes"
WHERE "topic" LIKE '%geometry%'
AND "air_date" >= '2010-01-01'
ORDER BY "air_date" ASC;
