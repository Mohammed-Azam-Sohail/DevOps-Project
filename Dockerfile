FROM python:3.14-alpine

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN adduser -D appuser && \
    apk upgrade --no-cache && \
    pip install --no-cache-dir --upgrade pip && \
    pip uninstall -y setuptools                             ## fix trivy vulnerability issue

COPY --chown=appuser:appuser devops-task-board/ .

USER appuser

EXPOSE 8080

CMD ["python", "app.py"]