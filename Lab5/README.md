# Лабораторна робота 5

Префіксні вирази та правила контролю стану датчиків (варіант 2).

## Файли
- `prefix.clp` - три інфіксні вирази, записані в префіксній формі;
- `sensors.clp` - шаблон sensor для 10 датчиків і правило попередження, якщо несправні три або більше датчиків (з фактом warning-issued, щоб попередження виводилось один раз);
- `sensors-no-guard.clp` - те саме правило без захисту, для демонстрації багаторазового виводу.

## Порядок завантаження (CLIPS 6.30)
```
(clear)
(load "prefix.clp")
(reset)
(run)                 ; 84, 89.5833333333333, -16.5714285714286

(clear)
(load "sensors.clp")
(reset)
(assert (faulty-input (id 2)))
(assert (faulty-input (id 8)))
(assert (faulty-input (id 9)))
(run)                 ; WARNING: 3 sensors are faulty: 2 8 9
```
