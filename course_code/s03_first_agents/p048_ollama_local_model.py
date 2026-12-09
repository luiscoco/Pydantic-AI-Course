# Prompt #48 - running a model in Ollama
# Run prompt: "Explain what an API is to a 10-year-old, in two sentences."
# Needs: Ollama installed and "ollama pull llama3.2" done once (about 2 GB)

import time

import httpx

OLLAMA = "http://localhost:11434"  # Ollama's local server: nothing leaves your computer

# 1. Which models are downloaded?
models = httpx.get(f"{OLLAMA}/api/tags").json()["models"]
for m in models:
    print(f"installed: {m['name']} ({m['size'] / 1e9:.1f} GB)")

# 2. Ask one of them a question with Ollama's own API (no Pydantic AI yet)
start = time.perf_counter()
reply = httpx.post(f"{OLLAMA}/api/generate", timeout=120, json={
    "model": "llama3.2",
    "prompt": "Explain what an API is to a 10-year-old, in two sentences.",
    "stream": False,
}).json()
print(f"answer ({time.perf_counter() - start:.1f} s, {reply['eval_count']} tokens):")
print(reply["response"])
