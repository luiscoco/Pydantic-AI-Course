# Prompt #233 - server-sent events
# Run: python p233_server_sent_events.py, then curl.exe -N "http://localhost:8000/chat?question=Do%20you%20sell%20helmets%3F"

from collections.abc import AsyncIterator

import uvicorn
from dotenv import load_dotenv
from fastapi import FastAPI
from fastapi.sse import EventSourceResponse, ServerSentEvent
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences."))

app = FastAPI(title="Ridgeway assistant")


@app.get("/chat", response_class=EventSourceResponse)  # Content-Type: text/event-stream
async def chat(question: str) -> AsyncIterator[ServerSentEvent]:
    async with agent.run_stream(question) as result:
        async for delta in result.stream_text(delta=True):
            yield ServerSentEvent(event="delta", data=delta)  # a named event with a piece of text
        usage = result.usage
    yield ServerSentEvent(event="done", data={"input_tokens": usage.input_tokens,
                                              "output_tokens": usage.output_tokens})


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
