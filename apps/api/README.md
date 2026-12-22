# API

## Призначення

REST API Dashboard: одиниці, зони, завдання, сповіщення.
Єдина точка доступу до бази даних. Веб-застосунок і симулятор працюють тільки через API.

## API

Документація ендпоінтів (OpenAPI): http://localhost:3000/docs після запуску.
Основні ресурси: /units, /zones, /tasks, /alerts.

## Запуск

    npm run dev --workspace apps/api

Змінні середовища (див. .env.example):

- DATABASE_URL - рядок підключення до PostgreSQL
- PORT - порт API, за замовчуванням 3000

## Залежності

- PostgreSQL 16+ з PostGIS - сховище даних (ADR-0002)
- Від API залежать: apps/web, apps/simulator
