FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    TZ=Europe/Moscow

WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends tzdata \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
# requirements.txt содержит UTF-8 BOM — снимаем, чтобы pip не спотыкался
RUN sed -i '1s/^\xEF\xBB\xBF//' requirements.txt \
    && pip install --no-cache-dir -r requirements.txt

COPY . .

RUN useradd -m -u 1000 app && chown -R app:app /app
USER app

CMD ["python", "main.py"]
