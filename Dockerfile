FROM python:3.10-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["sh", "-c", "\
    python -c 'from db import init_database; init_database()' && \
    gunicorn -b 0.0.0.0:8000 main:website \
"] 