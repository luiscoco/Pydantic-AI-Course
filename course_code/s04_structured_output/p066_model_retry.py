# Prompt #66 - raising ModelRetry
# Run prompt: "Write a headline for: The city council voted 7-2 to close Main Street to cars on Sundays."

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent, ModelRetry

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Headline(BaseModel):
    text: str = Field(description="At most 6 words, present tense")


agent = Agent("anthropic:claude-haiku-5-5", output_type=Headline, retries=3)


@agent.output_validator
def at_most_six_words(h: Headline) -> Headline:
    words = len(h.text.split())
    print(f"  checking: {h.text!r} ({words} words)")
    if words > 6:
        # The message goes back to the model, which tries again
        raise ModelRetry(f"{words} words is too long: remove {words - 6} word(s).")
    return h


news = "The city council voted 7-2 to close Main Street to cars on Sundays."
result = agent.run_sync(f"Write a headline for: {news}")
print("final:", result.output.text)
print("requests:", result.usage.requests)
