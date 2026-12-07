# Prompt #39 - How instructions and system prompts behave with history
# Run prompts: "Hello!", then "What is the capital of Italy?" (to a second agent)

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

MODEL = "anthropic:claude-haiku-5-5"
RULE = "Answer every question with one word, in capital letters."

with_system_prompt = Agent(MODEL, system_prompt=RULE)
with_instructions = Agent(MODEL, instructions=RULE)
plain = Agent(MODEL)  # no rule at all

for name, first_agent in [("system_prompt", with_system_prompt),
                          ("instructions", with_instructions)]:
    first = first_agent.run_sync("Hello!")
    # The plain agent continues the SAME conversation.
    second = plain.run_sync("What is the capital of Italy?",
                            message_history=first.all_messages())
    print(f"{name:<14} -> {second.output}")
