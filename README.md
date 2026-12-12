# DM Forge — Помощник для проведения D&D партий (DM Screen Only)

**DM Forge** — автономное кроссплатформенное настольное приложение на **C++17** и **Qt 6 Widgets**, разработанное для Мастера Подземелий (Dungeon Master) при проведении настольных ролевых игр по правилам D&D 5e.

---

## Основные возможности

* **Трекер инициативы и боя:** управление очередью ходов, очками здоровья (HP), классом доспеха (AC), состояниями и автоматический расчёт сложности спасбросков концентрации $\text{DC} = \max(10, \lfloor \text{Damage}/2 \rfloor)$.
* **Режиссёр боя и анализатор накала (`Live Tension Engine`):** детерминированный расчёт индекса напряжённости сцены (`TensionScore`) по скользящему окну DPR за 3 раунда и срабатывание сценарных триггеров.
* **Инструменты за ширмой Мастера:** генератор закрытых бросков кубиков (`d4`–`d100`), локальный бестиарий с фильтрацией по классу опасности (CR) и типу существа, экспорт хроники боя в Markdown/JSON.
* **Отказоустойчивое автосохранение:** неблокирующая асинхронная запись состояния сессии через временные файлы (`*.tmp` $\rightarrow$ `*.json`) и `QSaveFile`.
* **Портативная поставка:** автономный дистрибутив `DMForge-v1.0-portable.zip`, не требующий установки системных пакетов Qt.

---

## Архитектура системы

Приложение спроектировано в соответствии с трёхслойной архитектурой (**MVVM** + **принцип инверсии зависимостей DIP**):

1. **`dmforge::ui` (Слой представления):** `MainWindow` и реактивная модель представления `MainViewModel`, взаимодействующая с ядром и хранилищем исключительно через абстрактные интерфейсы (`IEncounterService`, `ITensionDirector`, `ISessionRepository`).
2. **`dmforge::core` (Слой доменной логики):** независимое от UI ядро на C++17 (`EncounterDirector`, `EncounterState`, `CombatantModel`, `TensionCalculator`, `CombatantRegistry`, `DiceRollerService`, `CombatChronicle`).
3. **`dmforge::infra` (Инфраструктурный слой):** подсистема персистентности (`JsonSessionStorage`), разделяющая сериализацию (`IJsonSerializer` / `QtJsonSerializer`) и атомарную запись файлов (`IAtomicFileWriter` / `AtomicFileWriter`).

---

## Проектная документация и архитектурные артефакты

### Спецификации и протоколы решений
* **Спецификация требований (SRS v0.2):** [`srs/srs-template.md`](srs/srs-template.md)
* **Спецификация системного дизайна (SDD v0.5):** [`sdd/sdd-template.md`](sdd/sdd-template.md) — представления `VIEW-001` — `VIEW-010` по стандарту IEEE 1016.
* **Журнал архитектурных решений (ADR-001 — ADR-005):** [`adr/adr-template.md`](adr/adr-template.md)
  * `ADR-001` — выбор кроссплатформенного GUI-фреймворка Qt 6 (Qt Widgets + C++17);
  * `ADR-002` — использование локального файлового хранилища JSON с атомарной записью вместо SQLite;
  * `ADR-003` — детерминированный движок анализа накала боя на базе скользящего окна DPR;
  * `ADR-004` — разделение ответственности слоёв и неблокирующее асинхронное автосохранение через `QSaveFile`;
  * `ADR-005` — инверсия зависимостей (DIP) в статической архитектуре, декомпозиция слоя персистентности и портативная поставка.
* **Протоколы переговоров и сценарии использования:** [`docs/communication/communication.md`](docs/communication/communication.md), [`docs/use-cases.md`](docs/use-cases.md)

### Статические UML-диаграммы (Лабораторная работа №6)
* **Диаграмма классов (`VIEW-008`):** [`diagrams/class_diagram.puml`](diagrams/class_diagram.puml) | [`images/class_diagram.png`](images/class_diagram.png)
* **Диаграмма компонентов (`VIEW-009`):** [`diagrams/component_diagram.puml`](diagrams/component_diagram.puml) | [`images/component_diagram.png`](images/component_diagram.png)
* **Диаграмма развёртывания (`VIEW-010`):** [`diagrams/deployment_diagram.puml`](diagrams/deployment_diagram.puml) | [`images/deployment_diagram.png`](images/deployment_diagram.png)

---

## Структура репозитория

```text
dm-forge/
├── adr/                    # Журнал архитектурных решений (adr-template.md: ADR-001 .. ADR-005)
├── diagrams/               # Исходные коды диаграмм в нотации PlantUML (*.puml)
├── docs/                   # Протоколы переговоров и документация вариантов использования
├── images/                 # Отрендеренные изображения диаграмм (*.png)
├── sdd/                    # Спецификация системного дизайна (sdd-template.md v0.5)
├── src/                    # Исходный код приложения (ui, core, infra)
├── srs/                    # Спецификация требований к ПО (srs-template.md)
└── README.md               # Обзор проекта и навигация по репозиторию
```

---

## Сборка и запуск

### Требования для сборки из исходного кода
* Компилятор с поддержкой **C++17** (MSVC 2022, GCC 11+ или Clang 14+)
* **CMake** версии `3.21` или выше
* **Qt 6** (`Core`, `Gui`, `Widgets`, `Concurrent`)

### Команды сборки

```bash
cmake -B build -S . -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
```