FROM python:3.12

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt --no-cache-dir

COPY . .

# Копируем entrypoint.sh из папки backend в корень контейнера
COPY entrypoint.sh /entrypoint.sh
# Делаем файл исполняемым
RUN chmod +x /entrypoint.sh

EXPOSE 8000

# Указываем, что при старте контейнера будет запущен entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]

# Эта команда (CMD) передастся в entrypoint.sh как аргумент "$@"
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "kittygram_backend.wsgi"]