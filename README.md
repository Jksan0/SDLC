# DM Forge — Помощник для проведения D&D партий (DM Screen Only)

Автономное кроссплатформенное настольное приложение на базе **C++17 и Qt 6**, предназначенное исключительно для Мастера Подземелий (Dungeon Master) при проведении настольных ролевых игр D&D 5e.

## Ключевые особенности
- **DM Screen Only:** закрытый интерфейс, с которым работает только Мастер; игроки не видят экран программы и не взаимодействуют с ней.
- **Трекер боевой сцены:** очередь инициативы, контроль HP, классов доспеха (AC), статусов (`Alive` / `Downed`) и автоматический расчёт сложности спасбросков концентрации $\text{DC} = \max(10, \lfloor \text{Damage}/2 \rfloor)$.
- **Режиссёр боя и анализатор накала (`Live Tension & Encounter Director`):** расчёт индекса напряжённости сражения в реальном времени по скользящему окну DPR за 3 раунда и система сценарных триггеров.
- **Локальный бестиарий и скрытые броски:** фильтрация существ по CR и типу (`data/bestiary.json`), генератор бросков `d4`–`d100`, неблокирующее атомарное автосохранение сессии (`QSaveFile`) и экспорт хроники боя в Markdown/JSON.

---

## Структура репозитория и проектной документации (ЛР №3 — ЛР №5)

### Спецификации и архитектурные решения
- `docs/glossary.md` — Глоссарий терминов предметной области D&D 5e и архитектуры системы.
- `docs/additional-specifications.md` — Дополнительные спецификации (ограничения производительности $< 50\text{ мс}$, RAM $\le 150\text{ МБ}$, автономности и безопасности).
- `docs/use-cases.md` — Детальные описания актёров и потоков событий для прецедентов `UC-01` — `UC-09`.
- `docs/communication/communication.md` — Протокол двух раундов переговоров с Заказчиком, эволюция итерационного плана и расчёт бюджета.
- `srs/srs-template.md` — Спецификация требований к ПО (`SRS v0.3`).
- `sdd/sdd-template.md` — Описание дизайна программного обеспечения (`SDD v0.4`, стандарт IEEE 1016) с матрицей приоритезации функционала и проектными представлениями `VIEW-001` — `VIEW-007`.
- `adr/adr-template.md` — Протоколы архитектурных решений (`ADR-001` — `ADR-004`).

### Модели UML 2.5 и SysML v2 (`diagrams/` и `images/`)
- `diagrams/dmforge-ui.sysml` — Декларативная модель пользовательского интерфейса на языке SysML v2.
- `diagrams/dmforge-usecase.puml` (`images/dmforge-usecase.png`) — Диаграмма вариантов использования (Use Case Diagram).
- `diagrams/dmforge-activity.puml` (`images/dmforge-activity.png`) — Диаграмма активности сценариев подготовки и проведения боя (Activity Diagram).
- `diagrams/dmforge-statemachine.puml` (`images/dmforge-statemachine.png`) — Диаграмма состояний жизненного цикла боевой сцены и системы (State Machine Diagram).
- `diagrams/dmforge-sequence.puml` (`images/dmforge-sequence.png`) — Диаграмма последовательности проведения хода боя `sd execute_combat_turn` (Sequence Diagram).
- `images/dmforge-architecture.png` — Диаграмма компонентов и слоёв приложения (`DMForge.UI`, `DMForge.Core`, `DMForge.Infrastructure`).
- `images/dmforge-classes.png` — Диаграмма классов логической модели данных и контрактов сервисов.

### Исходный код и данные (`src/` и `data/`)
- `CMakeLists.txt` — Конфигурация сборки проекта C++17 / Qt 6.
- `src/core/` — Доменное ядро (`CombatantModel`, `EncounterService`, `EncounterDirector`, `DiceRollerService`, `CombatChronicle`).
- `src/infrastructure/` — Локальное хранилище (`JsonSessionStorage` на базе `QSaveFile`, `JsonBestiaryRepo`, `FileLogger`).
- `src/ui/` — Слой представления MVVM (`MainViewModel`, `MainWindow`).
- `data/bestiary.json` — Базовый локальный бестиарий в формате UTF-8 JSON.
