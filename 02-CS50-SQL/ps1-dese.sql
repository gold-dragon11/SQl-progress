-- CS50 SQL, Problem Set 1: DESE (школи й округи штату Массачусетс). SQLite.
-- Таблиці: schools, districts, graduation_rates, expenditures, staff_evaluations.

-- 1. Назви й міста державних шкіл (чартерні не беремо)
SELECT "name", "city"
FROM "schools"
WHERE "type" = 'Public School';

-- 2. Округи, які більше не функціонують: у назві в кінці "(non-op)"
SELECT "name"
FROM "districts"
WHERE "name" LIKE '%(non-op)';

-- 3. Середні витрати на одного учня по всіх округах (одне число)
SELECT AVG("per_pupil_expenditure") AS "Average District Per-Pupil Expenditure"
FROM "expenditures";

-- 4. Топ-10 міст за кількістю державних шкіл
SELECT "city", COUNT(*)
FROM "schools"
WHERE "type" = 'Public School'
GROUP BY "city"
ORDER BY COUNT(*) DESC, "city" ASC
LIMIT 10;

-- 5. Міста, де державних шкіл 3 або менше
SELECT "city", COUNT(*)
FROM "schools"
WHERE "type" = 'Public School'
GROUP BY "city"
HAVING COUNT(*) <= 3
ORDER BY COUNT(*) DESC, "city" ASC;

-- 6. Школи зі 100% випуском
SELECT "name"
FROM "schools"
WHERE "id" IN (
    SELECT "school_id"
    FROM "graduation_rates"
    WHERE "graduated" = 100
);

-- 7. Школи округу Cambridge (саме округ з такою назвою)
SELECT "name"
FROM "schools"
WHERE "district_id" IN (
    SELECT "id"
    FROM "districts"
    WHERE "name" = 'Cambridge'
);

-- 8. Назви округів і кількість учнів
SELECT "districts"."name", "expenditures"."pupils"
FROM "districts"
JOIN "expenditures" ON "districts"."id" = "expenditures"."district_id";

-- 9. Округ (або округи) з найменшою кількістю учнів: підзапит із MIN, а не LIMIT 1,
--    бо мінімум може збігатися в кількох округів
SELECT "districts"."name"
FROM "districts"
JOIN "expenditures" ON "districts"."id" = "expenditures"."district_id"
WHERE "expenditures"."pupils" = (
    SELECT MIN("pupils") FROM "expenditures"
);

-- 10. Топ-10 державних округів за витратами на учня
SELECT "districts"."name", "expenditures"."per_pupil_expenditure"
FROM "districts"
JOIN "expenditures" ON "districts"."id" = "expenditures"."district_id"
WHERE "districts"."type" = 'Public School District'
ORDER BY "expenditures"."per_pupil_expenditure" DESC
LIMIT 10;

-- 11. Школи, витрати на учня їхнього округу і відсоток випуску
SELECT "schools"."name", "expenditures"."per_pupil_expenditure", "graduation_rates"."graduated"
FROM "schools"
JOIN "expenditures" ON "schools"."district_id" = "expenditures"."district_id"
JOIN "graduation_rates" ON "schools"."id" = "graduation_rates"."school_id"
ORDER BY "expenditures"."per_pupil_expenditure" DESC, "schools"."name";

-- 12. Державні округи, де і витрати на учня, і частка зразкових вчителів вищі за середні
SELECT "districts"."name", "expenditures"."per_pupil_expenditure", "staff_evaluations"."exemplary"
FROM "districts"
JOIN "expenditures" ON "districts"."id" = "expenditures"."district_id"
JOIN "staff_evaluations" ON "districts"."id" = "staff_evaluations"."district_id"
WHERE "districts"."type" = 'Public School District'
AND "expenditures"."per_pupil_expenditure" > (
    SELECT AVG("per_pupil_expenditure") FROM "expenditures"
)
AND "staff_evaluations"."exemplary" > (
    SELECT AVG("exemplary") FROM "staff_evaluations"
)
ORDER BY "staff_evaluations"."exemplary" DESC, "expenditures"."per_pupil_expenditure" DESC;
