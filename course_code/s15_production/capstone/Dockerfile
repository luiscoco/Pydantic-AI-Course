# Prompt #250 - capstone deployment
FROM python:3.13-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY p242_models.py p243_architecture.py p244_tools.py p245_agent.py p246_api.py p247_memory.py ./

# Settings for a container: listen on all interfaces, keep the database in a volume
ENV APP_HOST=0.0.0.0 \
    APP_PORT=8000 \
    APP_DB_PATH=/data/workshop.db
VOLUME /data

# Run as a normal user, not root
RUN useradd --create-home app && mkdir -p /data && chown app /data
USER app

EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8000/health')"
CMD ["python", "p247_memory.py"]
