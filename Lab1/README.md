# Лабораторна робота 1

Операції з фактами (assert, retract, facts), конструкція deffacts, прості правила та шаблони фактів у CLIPS.

## Файли
- `week.clp` - deffacts з фактами про дні тижня;
- `days.txt` - ті самі факти для завантаження командою load-facts;
- `today.clp` - просте правило what-day;
- `simple.clp` - шаблон person зі звичайними слотами;
- `people.clp` - шаблон person з обмеженнями (multislot name, тип INTEGER, allowed-values) і факти;
- `find-men.clp`, `find-women.clp`, `find-name.clp`, `find-age.clp` - правила пошуку людей.

## Порядок завантаження (CLIPS 6.30)
```
(clear)
(load "week.clp")
(load "today.clp")
(reset)
(run)                 ; Today is Thursday

(clear)
(load-facts "days.txt")
(facts)

(clear)
(load "people.clp")
(load "find-men.clp")
(load "find-women.clp")
(load "find-name.clp")
(load "find-age.clp")
(reset)
(run)
```
