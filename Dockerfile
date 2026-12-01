FROM python:3.13.9-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app
COPY requeriments.txt ./
RUN pip install --no-cache-dir -r requeriments.txt
COPY app.py ./

RUN mkdir -p /data /app/credentials \
    && chown -R 10001:10001 /app /data
USER 10001:10001

EXPOSE 5000
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "1", "--threads", "4", "--access-logfile", "-", "--error-logfile", "-", "app:app"]
