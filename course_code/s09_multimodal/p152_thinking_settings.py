# Prompt #152 - turning on thinking in model settings
# Run prompt: a scheduling puzzle, answered by Claude and OpenAI with the same thinking setting

import time

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.settings import ModelSettings

load_dotenv()  # reads ANTHROPIC_API_KEY and OPENAI_API_KEY from the .env file

# thinking=True is set once, on the agent, and works the same way on every provider
agent = Agent("anthropic:claude-haiku-5-5", instructions="Give only the final answer, in one sentence.",
              model_settings=ModelSettings(thinking=True, max_tokens=8000))

puzzle = ("Ana, Ben and Carla each have one meeting: at 9, 10 or 11. Ben's meeting is not at 9. "
          "Carla's meeting is right after Ana's. Who meets at 11?")

for model in ["anthropic:claude-haiku-5-5", "openai:gpt-5.6-luna"]:
    for thinking in [False, True]:
        t0 = time.perf_counter()
        result = agent.run_sync(puzzle, model=model, model_settings=ModelSettings(thinking=thinking))
        u = result.usage
        print(f"{model:<27} thinking={thinking!s:<5} {time.perf_counter() - t0:4.1f}s  "
              f"thinking tokens: {u.output_reasoning_tokens:>4}  -> {result.output}")
