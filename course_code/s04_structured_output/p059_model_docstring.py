# Prompt #59 - docstrings on output models
# Run prompt: "Write a headline for: The city council voted 7-2 to close Main Street to cars on Sundays."

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class DocOnly(BaseModel):
    """A newspaper headline: at most 6 words, present tense."""

    text: str


class OnField(BaseModel):
    """A newspaper headline."""

    text: str = Field(description="At most 6 words, present tense")


news = "The city council voted 7-2 to close Main Street to cars on Sundays."
for model in (DocOnly, OnField):
    out = Agent("anthropic:claude-haiku-5-5", output_type=model).run_sync(
        f"Write a headline for: {news}").output
    print(f"{model.__name__:<8} {len(out.text.split()):>2} words: {out.text}")
