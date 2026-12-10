# Prompt #134 - several runs with asyncio.gather
# Run prompt: "Translate 'Good morning, how are you?' into <language>." for 5 languages

import asyncio
import time

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Reply with the translation only.")
LANGUAGES = ["Spanish", "French", "German", "Japanese", "Portuguese"]


async def translate(language: str) -> str:
    result = await agent.run(f"Translate 'Good morning, how are you?' into {language}.")
    return f"{language:<11} {result.output}"


async def main() -> None:
    t0 = time.perf_counter()
    for language in LANGUAGES:  # one after the other
        await translate(language)
    sequential = time.perf_counter() - t0

    t0 = time.perf_counter()
    lines = await asyncio.gather(*(translate(lang) for lang in LANGUAGES))  # all at once
    concurrent = time.perf_counter() - t0

    print("\n".join(lines))  # gather keeps the order of its inputs
    print(f"one after the other: {sequential:.1f} s | with gather: {concurrent:.1f} s")


asyncio.run(main())
