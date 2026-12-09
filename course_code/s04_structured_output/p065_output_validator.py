# Prompt #65 - @agent.output_validator
# Run prompt: "Suggest 5 tags for a blog post about cooking pasta in Italy."

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Tags(BaseModel):
    tags: list[str]


agent = Agent("anthropic:claude-haiku-5-5", output_type=Tags)


@agent.output_validator
def clean_tags(tags: Tags) -> Tags:
    # Runs after Pydantic validation; whatever it returns becomes result.output
    print("model sent:", tags.tags)
    cleaned = {t.strip().lower().replace(" ", "-") for t in tags.tags}
    return Tags(tags=sorted(cleaned))


result = agent.run_sync("Suggest 5 tags for a blog post about cooking pasta in Italy.")
print("you get:   ", result.output.tags)
