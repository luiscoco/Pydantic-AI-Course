# Prompt #235 - connecting the page to the API
# Run: python p235_chat_app.py, open http://localhost:8000, ask "Do you sell kids' bikes?" then "From what age?"

from collections.abc import AsyncIterator
from pathlib import Path

import uvicorn
from dotenv import load_dotenv
from fastapi import FastAPI, Query
from fastapi.responses import FileResponse
from fastapi.sse import EventSourceResponse, ServerSentEvent
from pydantic_ai import Agent, ModelMessage

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences."))

app = FastAPI(title="Ridgeway assistant")
sessions: dict[str, list[ModelMessage]] = {}  # session id -> message history (in memory: lost on restart)


@app.get("/")
async def page() -> FileResponse:
    return FileResponse(Path(__file__).parent / "chat_app.html")


@app.get("/chat", response_class=EventSourceResponse)
async def chat(session: str, question: str = Query(min_length=1, max_length=500)) -> AsyncIterator[ServerSentEvent]:
    async with agent.run_stream(question, message_history=sessions.get(session, [])) as result:
        async for delta in result.stream_text(delta=True):
            yield ServerSentEvent(event="delta", data=delta)
    sessions[session] = result.all_messages()  # the history for the next question of this page
    usage = result.usage
    yield ServerSentEvent(event="done", data={"input_tokens": usage.input_tokens,
                                              "output_tokens": usage.output_tokens})


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
