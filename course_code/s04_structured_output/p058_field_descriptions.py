# Prompt #58 - Field descriptions as instructions
# Run prompt: the same product text, with and without Field descriptions.

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

text = "Trail shoes, waterproof, 129.90 dollars, on sale from 1 March 2027"


class Plain(BaseModel):
    price: float
    start: str


class Described(BaseModel):
    price: int = Field(description="Price in euro cents (1 USD = 0.92 EUR)")
    start: str = Field(description="Sale start date in ISO format YYYY-MM-DD")


for model in (Plain, Described):
    out = Agent("anthropic:claude-haiku-5-5", output_type=model).run_sync(text).output
    print(f"{model.__name__:<9}", out)
