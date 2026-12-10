# Prompt #146 - ImageUrl
# Run prompt: "What breed is this dog, and what is it doing?" + a photo from the web

from dotenv import load_dotenv
from pydantic_ai import Agent, ImageUrl

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in two sentences.")

photo = ImageUrl("https://storage.googleapis.com/download.tensorflow.org/example_images/YellowLabradorLooking_new.jpg")
result = agent.run_sync(["What breed is this dog, and what is it doing?", photo])  # a list: text + image

print(result.output)
print("input tokens:", result.usage.input_tokens)  # the image counts as input tokens too
