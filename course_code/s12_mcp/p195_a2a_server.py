# Prompt #195 - exposing an agent with agent_to_a2a()
# Run it in its own terminal, then run p196_a2a_client.py in a second terminal.

import uvicorn
from dotenv import load_dotenv
from fasta2a.pydantic_ai import agent_to_a2a
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

translator = Agent("anthropic:claude-haiku-5-5", name="translator",
                   instructions="You are a translation service. The user sends English text to translate into "
                                "Spanish, or asks you to adjust your last translation (for example: more formal, "
                                "shorter). Reply with the Spanish text only.")

# One line turns the agent into an A2A server (an ASGI app), with an agent card that describes it
app = agent_to_a2a(translator, url="http://localhost:8001",
                   description="Translates English text into Spanish.")

if __name__ == "__main__":
    uvicorn.run(app, port=8001)
