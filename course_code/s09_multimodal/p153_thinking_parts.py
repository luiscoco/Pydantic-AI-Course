# Prompt #153 - reading thinking parts
# Run prompt: the three mislabelled boxes puzzle, then print the thinking and the answer

import textwrap

from dotenv import load_dotenv
from pydantic_ai import Agent, TextPart, ThinkingPart

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", model_settings={"thinking": True, "max_tokens": 8000})

result = agent.run_sync(
    "Three boxes are labelled 'apples', 'oranges' and 'mixed', and every label is wrong. "
    "You may take one fruit from one box. Which box do you pick from, and why? Answer in two sentences."
)

for part in result.response.parts:  # the last ModelResponse: thinking first, then the answer
    if isinstance(part, ThinkingPart):
        print(f"THINKING ({len(part.content)} characters, a summary written by the model):")
        print(textwrap.indent(textwrap.shorten(part.content, 700), "  "))
    elif isinstance(part, TextPart):
        print("ANSWER:")
        print(textwrap.indent(textwrap.fill(part.content, 100), "  "))
print("\nresult.output has only the answer:", result.output == result.response.text)
