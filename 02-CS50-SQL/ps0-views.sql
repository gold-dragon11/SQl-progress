-- CS50 SQL, Problem Set 0: 36 Views (гравюри Хокусая і Хірошіґе). SQLite.
-- Таблиця views: id, print_number, english_title, japanese_title, artist,
--                average_color, brightness, contrast, entropy.

-- 1. Японська і англійська назви кожної гравюри (японська першою)
SELECT "japanese_title", "english_title"
FROM "views";

-- 2. Середні кольори гравюр Хокусая, де в англійській назві є "river"
SELECT "average_color"
FROM "views"
WHERE "artist" = 'Hokusai'
AND "english_title" LIKE '%river%';

-- 3. Скільки гравюр Хокусая мають "Fuji" в англійській назві
SELECT COUNT(*)
FROM "views"
WHERE "artist" = 'Hokusai'
AND "english_title" LIKE '%Fuji%';

-- 4. Скільки гравюр Хірошіґе згадують "Eastern Capital"
SELECT COUNT(*)
FROM "views"
WHERE "artist" = 'Hiroshige'
AND "english_title" LIKE '%Eastern Capital%';

-- 5. Найвищий контраст серед гравюр Хокусая
SELECT MAX("contrast") AS "Maximum Contrast"
FROM "views"
WHERE "artist" = 'Hokusai';

-- 6. Середня ентропія гравюр Хірошіґе, округлена до двох знаків
SELECT ROUND(AVG("entropy"), 2) AS "Hiroshige Average Entropy"
FROM "views"
WHERE "artist" = 'Hiroshige';

-- 7. П'ять найяскравіших гравюр Хірошіґе, від найяскравішої
SELECT "english_title"
FROM "views"
WHERE "artist" = 'Hiroshige'
ORDER BY "brightness" DESC
LIMIT 5;

-- 8. П'ять гравюр Хокусая з найменшим контрастом, від найменшого
SELECT "english_title"
FROM "views"
WHERE "artist" = 'Hokusai'
ORDER BY "contrast" ASC
LIMIT 5;

-- 9. Назва і художник найяскравішої гравюри з усіх 72 (без фільтра за художником)
SELECT "english_title", "artist"
FROM "views"
ORDER BY "brightness" DESC
LIMIT 1;

-- 10. Власне питання: п'ять найскладніших за ентропією гравюр Хірошіґе
--     (AS перейменовує колонки, WHERE відбирає художника, ORDER BY сортує)
SELECT "english_title" AS "Title", "entropy" AS "Entropy"
FROM "views"
WHERE "artist" = 'Hiroshige'
ORDER BY "entropy" DESC
LIMIT 5;
