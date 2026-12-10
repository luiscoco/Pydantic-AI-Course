# Prompt #139 - partial validation while streaming
# Run prompt: "Write a short product description for noise-cancelling headphones."

import asyncio

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Product(BaseModel):
    name: str
    price_eur: float
    description: str  # last: the long field that grows while streaming


agent = Agent("anthropic:claude-haiku-5-5", output_type=Product,
              instructions="Keep the description under 150 characters.")
calls = {"partial": 0, "final": 0}


@agent.output_validator
def check(ctx: RunContext, product: Product) -> Product:
    if ctx.partial_output:  # while streaming, the object is incomplete: don't judge it yet
        calls["partial"] += 1
        return product
    calls["final"] += 1
    if product.price_eur <= 0:
        raise ModelRetry("The price must be positive.")
    return product


async def main() -> None:
    async with agent.run_stream("Write a short product description for noise-cancelling headphones.") as result:
        async for partial in result.stream_output(debounce_by=None):  # every update
            print(f"{partial.name[:25]!r:<28} description: {len(partial.description):>3} chars, "
                  f"price: {partial.price_eur}")
    print("validator calls:", calls)


asyncio.run(main())
