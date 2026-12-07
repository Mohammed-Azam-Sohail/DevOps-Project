FROM python:3.14-alpine

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN adduser -D appuser && \
    apk upgrade --no-cache && \
    pip install --no-cache-dir --upgrade pip && \
    rm -rf /usr/local/lib/python*/ensurepip/_bundled/setuptools* \
           /usr/local/lib/python*/site-packages/setuptools*

COPY --chown=appuser:appuser devops-task-board/ .

USER appuser

EXPOSE 8080

CMD ["python", "app.py"]