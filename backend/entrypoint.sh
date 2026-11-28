#!/bin/sh

# Ждем, пока база данных поднимется, используя встроенные средства Django
echo "Waiting for postgres..."
until python manage.py migrate --check >/dev/null 2>&1; do
  sleep 1
done
echo "PostgreSQL started"

# Применяем миграции
python manage.py migrate --noinput

# Собираем статику
python manage.py collectstatic --noinput

# Выполняем команду, переданную через CMD (запуск gunicorn)
exec "$@"