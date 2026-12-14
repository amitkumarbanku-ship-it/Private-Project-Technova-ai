
FROM python:3.11-slim

WORKDIR /app

COPY source/TECHNOVA-AI-Android-APK-Integrated-Source.zip /tmp/source.zip

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && mkdir -p /tmp/technova \
    && unzip -q /tmp/source.zip -d /tmp/technova \
    && cp -a /tmp/technova/TECHNOVA-AI-2.0/backend/. /app/ \
    && pip install --no-cache-dir -r requirements.txt \
    && rm -rf /tmp/technova /tmp/source.zip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-10000}"]
