# Лабораторна робота 2

Шаблони фактів (deftemplate) і бази фактів (deffacts).

## Файли
- `family.clp` - шаблони father-of, mother-of, parents-of, role, gender і факти про родину Tom, Susan, John (9 фактів);
- `computers.clp` - семантична мережа класифікації комп'ютерів (варіант 7): шаблони ako та is-a і 17 фактів.

## Порядок завантаження (CLIPS 6.30)
```
(clear)
(load "family.clp")
(reset)
(facts)

(clear)
(load "computers.clp")
(reset)
(facts)
```
