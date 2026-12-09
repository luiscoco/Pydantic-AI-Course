# Prompt #46 - Google Gemini model strings
# Run prompt: "Explain what an API is to a 10-year-old, in two sentences."
# Needs: GOOGLE_API_KEY in .env (free key at aistudio.google.com)

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads GOOGLE_API_KEY from the .env file

# "google:" uses the Gemini API with an API key
agent = Agent("google:gemini-3.8-flash", instructions="Answer in plain English.")

result = agent.run_sync("Explain what an API is to a 10-year-old, in two sentences.")
print(result.output)
print(result.usage)
