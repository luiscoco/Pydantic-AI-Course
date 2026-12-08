# Prompt #43 - max_tokens
# Run prompt: "Explain how a rainbow forms." with a generous and a very small token limit.

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")

for limit in (1000, 60):
    # max_tokens: the most tokens the model may write in one reply (thinking included)
    result = agent.run_sync(
        "Explain how a rainbow forms.",
        model_settings={"thinking": "low", "max_tokens": limit},
    )
    print(f"max_tokens={limit}: {result.usage.output_tokens} tokens written, "
          f"finish_reason={result.response.finish_reason!r}")
    print("   ", result.output.replace("\n", " ")[:90], "...")
