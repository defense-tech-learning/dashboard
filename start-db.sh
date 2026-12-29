#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

run_psql() {
  docker compose exec -T db psql -U dashboard -d dashboard -v ON_ERROR_STOP=1 "$@"
}

# 1. База
docker compose up -d --wait db

# 2. Міграції, яких ще немає в schema_migrations
applied=$(run_psql -At -c 'SELECT name FROM schema_migrations' 2>/dev/null || true)

for f in db/migrations/*.sql; do
  if grep -qxF "$(basename "$f")" <<< "$applied"; then continue; fi
  echo "Застосовую $f"
  run_psql -q --single-transaction -f - < "$f"
done

# 3. Тестові дані, якщо база порожня
if [ "$(run_psql -At -c 'SELECT count(*) FROM zones')" = 0 ]; then
  echo 'Додаю тестові дані'
  run_psql -q --single-transaction -f - < db/seed.sql
fi

echo 'База готова'
