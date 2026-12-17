# Лабораторна робота 3

База правил (defrule) експертної системи.

## Файли
- `family.clp` - шаблони і факти про родину (з лабораторної роботи 2);
- `family-rules.clp` - правила, що формують речення про батька, матір, батьків, ролі та стать;
- `shrubs.clp` - експертна система вибору чагарнику за потрібними характеристиками (варіант 6).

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
(run)
```
Для прикладу виводяться tatarian-dogwood, sweet-pepperbush і bayberry.
