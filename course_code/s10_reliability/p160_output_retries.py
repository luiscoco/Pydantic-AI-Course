# Prompt #160 - output retries
# Run prompt: "Suggest a name for a coffee shop next to a library." The sign fits 12 characters

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry
from pydantic_ai.messages import is_retry

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class ShopName(BaseModel):
    name: str


# retries={"output": 3}: up to 3 extra tries when the output is rejected (tools keep the default of 1)
agent = Agent("anthropic:claude-haiku-5-5", output_type=ShopName, retries={"output": 3},
              instructions="Suggest long, descriptive names.")  # a bad instruction: names get too long


@agent.output_validator
def fits_the_sign(shop: ShopName) -> ShopName:
    if len(shop.name) > 12:
        raise ModelRetry(f"{shop.name!r} has {len(shop.name)} characters; the sign fits 12.")
    return shop


result = agent.run_sync("Suggest a name for a coffee shop next to a library.")

for msg in result.all_messages():
    for part in msg.parts:
        if is_retry(part):  # a rejection Pydantic AI sent back to the model
            print(f"  rejected: {part.content}")
print("final name:", result.output.name, "| requests:", result.usage.requests)
