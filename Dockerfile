FROM python:3.14-alpine

WORKDIR /app

RUN adduser -D appuser

COPY --chown=appuser:appuser devops-task-board/ .

USER appuser

EXPOSE 8080

CMD ["python", "app.py"]