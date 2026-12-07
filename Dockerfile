FROM python:3.14-alpine

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN adduser -D appuser && \
    apk upgrade --no-cache && \
    ## pip install -r requirements.txt --> for future use, when requirements.txt is required to the project
    python -m pip uninstall -y pip && \
    rm -rf /usr/local/lib/python*/ensurepip

COPY --chown=appuser:appuser devops-task-board/ .

USER appuser

EXPOSE 8080

CMD ["python", "app.py"]