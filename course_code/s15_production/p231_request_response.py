# Prompt #231 - request and response models
# Run: python p231_request_response.py, then POST a question as JSON, then a question that is too short

from typing import Literal

import uvicorn
from dotenv import load_dotenv
from fastapi import FastAPI
from pydantic import BaseModel, Field
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Question(BaseModel):  # the request body: FastAPI validates it before your code runs
    question: str = Field(min_length=5, max_length=500)
    customer_name: str | None = None


class Answer(BaseModel):  # the agent's output
    answer: str
    topic: Literal["products", "repairs", "orders", "other"]
    needs_human: bool = Field(description="True if a person from the shop must follow up")


class AskResponse(Answer):  # the response: the agent's output plus what the API adds
    input_tokens: int
    output_tokens: int


agent = Agent("anthropic:claude-haiku-5-5", output_type=Answer, instructions=(
    "You are the assistant of Ridgeway Cycles, a bike shop with workshops in Leeds and York. "
    "It sells road, gravel, city, kids' (from age 3) and electric bikes, helmets and accessories. "
    "Answer in at most two sentences. Use the customer's name if you have it."))

app = FastAPI(title="Ridgeway assistant")


@app.post("/ask")
async def ask(body: Question) -> AskResponse:  # the return type is the response model
    prompt = f"Customer: {body.customer_name or 'unknown'}\nQuestion: {body.question}"
    result = await agent.run(prompt)
    usage = result.usage
    return AskResponse(**result.output.model_dump(), input_tokens=usage.input_tokens,
                       output_tokens=usage.output_tokens)


if __name__ == "__main__":
    uvicorn.run(app, port=8000)
