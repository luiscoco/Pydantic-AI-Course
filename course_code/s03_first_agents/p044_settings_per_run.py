# Prompt #44 - settings per agent vs per run
# Run prompt: "Describe Paris." with the agent's default settings, then with a per-run override.

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

# Defaults for every run of this agent: little thinking, short replies
agent = Agent(
    "anthropic:claude-haiku-5-5",
    model_settings={"thinking": "low", "max_tokens": 120},
)

default = agent.run_sync("Describe Paris.")
print("agent defaults :", default.usage.output_tokens, "tokens,", default.response.finish_reason)

# A run can override some settings; the others keep the agent's value (thinking stays "low")
longer = agent.run_sync("Describe Paris.", model_settings={"max_tokens": 1500})
print("run override   :", longer.usage.output_tokens, "tokens,", longer.response.finish_reason)
