# Prompt #54 - output_type=bool
# Run prompt: one yes/no question per review: "Is this review positive?"

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", output_type=bool,
              instructions="Answer whether the review is positive.")

reviews = ["Arrived early and works perfectly.", "Broke after two days.", "Not bad at all!"]
for review in reviews:
    positive = agent.run_sync(review).output
    print("👍" if positive else "👎", review)
