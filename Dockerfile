# Використовуємо легку версію Python
FROM python:3.10-slim

# Встановлюємо робочу папку в контейнері
WORKDIR /app

# Копіюємо список бібліотек
COPY requirements.txt .

# Встановлюємо numpy
RUN pip install --no-cache-dir -r requirements.txt

# Копіюємо твій файл із кодом
COPY . .

# Запуск скрипта
CMD ["python", "main.py"]