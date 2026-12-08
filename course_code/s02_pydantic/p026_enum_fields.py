# Prompt #26 - Enum fields
# Run prompt: "The delivery was two days late, but the support team was wonderful."

from dotenv import load_dotenv
from enum import Enum

from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Sentiment(str, Enum):
    POSITIVE = "positive"
    NEGATIVE = "negative"
    MIXED = "mixed"


class Feedback(BaseModel):
    sentiment: Sentiment
    topic: str


# Text values become Enum members.
manual = Feedback(sentiment="positive", topic="price")
print(manual.sentiment, manual.sentiment is Sentiment.POSITIVE)

agent = Agent("anthropic:claude-haiku-5-5", output_type=Feedback)
feedback = agent.run_sync(
    "The delivery was two days late, but the support team was wonderful."
).output
print(feedback.sentiment.value, "-", feedback.topic)

# Your code compares with names, not with strings that could have typos.
if feedback.sentiment == Sentiment.MIXED:
    print("Good and bad points: send it to a human.")
