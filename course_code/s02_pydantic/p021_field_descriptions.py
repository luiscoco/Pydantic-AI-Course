# Prompt #21 - Field descriptions
# Run prompt: "Recommend a feel-good movie for a rainy Sunday."

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Movie(BaseModel):
    title: str = Field(description="The original title of the movie")
    year: int = Field(description="Year of release")
    reason: str = Field(description="Why it fits the request, in one short sentence")


# 1. The descriptions are stored in the model's JSON Schema...
for name, info in Movie.model_json_schema()["properties"].items():
    print(f"{name:<7} {info['description']}")

# 2. ...and Pydantic AI sends that schema to the model, so it knows what to write.
agent = Agent("anthropic:claude-haiku-5-5", output_type=Movie)
movie = agent.run_sync("Recommend a feel-good movie for a rainy Sunday.").output
print(f"\n{movie.title} ({movie.year}): {movie.reason}")
