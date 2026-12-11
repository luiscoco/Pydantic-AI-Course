# Prompt #230 - a FastAPI endpoint that runs an agent
# Run: python p230_fastapi_endpoint.py, then ask "Do you repair e-bikes?" from a second terminal

import uvicorn
from dotenv import load_dotenv
from fastapi import FastAPI
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences."))

app = FastAPI(title="Ridgeway assistant")  # one agent, created once, shared by every request


@app.get("/ask")
async def ask(question: str) -> dict[str, str]:  # ?question=... in the URL
    result = await agent.run(question)  # await: the server serves other requests while the model works
    return {"answer": result.output}


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
