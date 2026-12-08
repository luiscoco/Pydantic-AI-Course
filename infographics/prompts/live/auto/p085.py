from typing import Literal
from pydantic import BaseModel, Field
from pydantic_ai import Agent

class Sentiment(BaseModel):
    label: Literal["positive", "negative", "neutral"]
    confidence: float = Field(ge=0, le=1)

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=Sentiment)
for text in ["Love it!", "Oh great, broken again."]:
    s = agent.run_sync(text).output
    print(f"{text:26} {s.label:9} {s.confidence:.2f}")

