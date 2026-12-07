FROM python:3.14-alpine

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN adduser -D appuser && \
    apk update && apk upgrade && apk add --no-cache && \
    pip install --no-cache-dir --upgrade pip "setuptools>=78.1.1" "urllib3>=2.8.0" "msgpack>=1.2.3" ## fix trivy vulnerability issue

COPY --chown=appuser:appuser devops-task-board/ .

USER appuser

EXPOSE 8080

CMD ["python", "app.py"]