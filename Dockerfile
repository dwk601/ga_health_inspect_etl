# syntax=docker/dockerfile:1
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN --mount=type=cache,id=dw-ga-health-inspect-etl-pip,target=/root/.cache/pip pip install -r requirements.txt && useradd --create-home etl
COPY ga_health_inspect ./ga_health_inspect
COPY schema.sql .
COPY tests ./tests
USER etl
ENTRYPOINT ["python", "-m", "ga_health_inspect"]
CMD []
