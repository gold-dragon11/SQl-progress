# CS50 SQL (Prometheus): запити

Розв'язки Problem Set 0 і 1 курсу **«Вступ до баз даних та мови SQL»** (Prometheus, переклад Harvard CS50 SQL, грудень 2026). СУБД: **SQLite**. Тексти завдань тут не публікуються, лише запити з коротким поясненням.

## Файли

| Файл | Завдання | Запитів | Що тренує |
| --- | --- | :---: | --- |
| [ps0-views.sql](ps0-views.sql) | Problem Set 0, 36 Views | 10 | `SELECT`, `WHERE`, `LIKE`, `COUNT`, `MAX`, `AVG`, `ROUND`, `ORDER BY`, `LIMIT`, `AS` |
| [ps0-cyberchase.sql](ps0-cyberchase.sql) | Problem Set 0, Cyberchase | 13 | `IS NULL`, дати та `BETWEEN`, `COUNT(DISTINCT)`, сортування |
| [ps1-dese.sql](ps1-dese.sql) | Problem Set 1, DESE | 12 | `JOIN`, підзапити, `GROUP BY`, `HAVING`, агрегати в умовах |

## Приклади

Округ (або округи) з найменшою кількістю учнів. Підзапит із `MIN` повертає всі збіги, а `LIMIT 1` загубив би округи з однаковим мінімумом:

```sql
SELECT "districts"."name"
FROM "districts"
JOIN "expenditures" ON "districts"."id" = "expenditures"."district_id"
WHERE "expenditures"."pupils" = (
    SELECT MIN("pupils") FROM "expenditures"
);
```

Міста з трьома чи меншою кількістю державних шкіл:

```sql
SELECT "city", COUNT(*)
FROM "schools"
WHERE "type" = 'Public School'
GROUP BY "city"
HAVING COUNT(*) <= 3
ORDER BY COUNT(*) DESC, "city" ASC;
```

Кількість серій за період. Дати в SQLite зберігаються текстом у форматі `YYYY-MM-DD`, тому `BETWEEN` працює і межі включені:

```sql
SELECT COUNT(*)
FROM "episodes"
WHERE "air_date" BETWEEN '2018-01-01' AND '2023-12-31';
```

## Що я виніс із розбору помилок

Синтаксис помилок не давав. Помилки були в читанні умови:

- **Загублена умова з питання.** У питанні про гравюри Хокусая фільтр `WHERE "artist" = 'Hokusai'` обов'язковий, інакше запит відповідає на інше питання.
- **Виведено не те.** Сортувати за однією колонкою ще не означає виводити її, а «підрахуй» це `COUNT`, а не список.
- **Лапки.** Назви колонок у подвійних лапках, текст і дати в одинарних.
- **`LIMIT 1` там, де можливі рівні значення.** Для «округ із найменшою кількістю учнів» правильно підзапит із `MIN`.

Перед здачею кожного запиту я перевіряю: які обмеження названо в питанні (кожне стає умовою в `WHERE`), що саме треба вивести (лише це йде в `SELECT`) і чи правдоподібне число в результаті.
