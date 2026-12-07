FROM python:3.14-alpine

WORKDIR /app

RUN adduser -D appuser && apk update && apk upgrade && apk add --no-cache bash

COPY --chown=appuser:appuser devops-task-board/ .

USER appuser

EXPOSE 8080

CMD ["python", "app.py"]