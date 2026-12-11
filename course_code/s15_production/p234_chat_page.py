# Prompt #234 - a minimal HTML chat page
# Run: python p234_chat_page.py, open http://localhost:8000 and ask "Do you sell kids' bikes?"

from pathlib import Path

import uvicorn
from dotenv import load_dotenv
from fastapi import FastAPI
from fastapi.responses import FileResponse
from pydantic import BaseModel, Field
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences."))

app = FastAPI(title="Ridgeway assistant")


class Question(BaseModel):
    question: str = Field(min_length=1, max_length=500)


@app.get("/")
async def page() -> FileResponse:  # the page and the API come from the same server
    return FileResponse(Path(__file__).parent / "chat_page.html")


@app.post("/ask")
async def ask(body: Question) -> dict[str, str]:
    result = await agent.run(body.question)
    return {"answer": result.output}


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
