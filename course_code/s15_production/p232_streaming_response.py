# Prompt #232 - StreamingResponse with run_stream
# Run: python p232_streaming_response.py, then python stream_client.py "How do I look after my bike chain?"

from collections.abc import AsyncIterator

import uvicorn
from dotenv import load_dotenv
from fastapi import FastAPI
from fastapi.responses import StreamingResponse
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in one short paragraph."))

app = FastAPI(title="Ridgeway assistant")


@app.get("/stream")
async def stream(question: str) -> StreamingResponse:
    async def text_chunks() -> AsyncIterator[str]:
        async with agent.run_stream(question) as result:
            async for delta in result.stream_text(delta=True):  # only the new text each time
                yield delta

    return StreamingResponse(text_chunks(), media_type="text/plain")  # sent piece by piece


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
