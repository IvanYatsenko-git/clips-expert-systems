# Лабораторна робота 4

Функції (deffunction) в експертних системах з лабораторної роботи 3.

## Файли
- `family.clp` - шаблони і факти про родину;
- `family-rules.clp` - функція say та правила, що будують речення через неї;
- `shrubs.clp` - вибір чагарнику з функціями count-wanted, has-all-wanted, print-shrub.

## Порядок завантаження (CLIPS 6.30)
```
(clear)
(load "family.clp")
(load "family-rules.clp")
(reset)
(run)

(clear)
(load "shrubs.clp")
(reset)
(assert (wanted (property cold-hardy)))
(assert (wanted (property shade-tolerant)))
(assert (search))
(run)
```
Факт (search) запускає пошук після введення всіх потрібних характеристик.
