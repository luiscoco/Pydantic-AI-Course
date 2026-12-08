# Prompt #6 - The same task with a raw SDK and with Pydantic AI
# Run prompt: "Tell me about Lisbon."

from dotenv import load_dotenv
import anthropic
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class City(BaseModel):
    name: str
    country: str
    population: int


PROMPT = "Tell me about Lisbon."

# A) Raw SDK: you build the request, take the text out and parse it yourself.
client = anthropic.Anthropic()
response = client.messages.create(
    model="claude-haiku-5-5",
    max_tokens=2000,  # room for the model's thinking plus the answer
    system="Reply ONLY with JSON: name, country, population (a number).",
    messages=[{"role": "user", "content": PROMPT}],
)
# The reply is a list of blocks (thinking, text, ...): keep only the text.
text = next(block.text for block in response.content if block.type == "text")
city_a = City.model_validate_json(text)  # fails if the model adds ``` or a sentence
print("Raw SDK:    ", city_a)

# B) Pydantic AI: describe the output once. The answer is already a City.
agent = Agent("anthropic:claude-haiku-5-5", output_type=City)
city_b = agent.run_sync(PROMPT).output
print("Pydantic AI:", city_b)
