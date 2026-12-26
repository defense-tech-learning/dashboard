# Dashboard

Панель ситуаційної обізнаності для оператора.
Навчальний проєкт.

## Швидкий старт

Потрібно: Node.js 22+, Docker

npm install
npm start --workspace @dashboard/simulator

## Структура

-apps/api - API
-apps/simulator - симулятор телеметрії
-docs - архітектура, ADR, глосарій

## Перевірки

npm run typecheck
npm run lint
npm run fmt:check

## Документація

-Архітектура

Контекст системи: Dashboard для оператора.
![Context](docs/architecture/Context.drawio.png)

Контейнери всередині Dashboard.
![Container](docs/architecture/Containers.drawio.png)

-Архітектурні рішення: docs/adr
