# Prompt #240 - a Dockerfile for the agent API (the chat app of Prompt #235)
FROM python:3.13-slim

WORKDIR /app

# Dependencies first: this layer is cached until requirements.txt changes
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Then the code and the page
COPY p235_chat_app.py chat_app.html ./

# Never copy .env into an image: the key is given when the container starts
EXPOSE 8000
CMD ["uvicorn", "p235_chat_app:app", "--host", "0.0.0.0", "--port", "8000"]
