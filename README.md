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

## База даних

Потрібно: Docker. та заповнений .env

    ./start-db.sh

Скрипт піднімає базу, застосовує нові міграції і додає тестові дані.
Почати з нуля: docker compose down -v, потім ./start-db.sh.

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
