# A client for Prompt #232: prints each chunk of a streamed response as it arrives, with its time.
# Run: python stream_client.py "your question"

import sys
import time

import httpx

question = sys.argv[1] if len(sys.argv) > 1 else "How do I look after my bike chain?"
start = time.perf_counter()
with httpx.stream("GET", "http://localhost:8000/stream", params={"question": question}, timeout=60) as response:
    for chunk in response.iter_text():
        print(f"{time.perf_counter() - start:5.2f}s  {chunk!r}")
