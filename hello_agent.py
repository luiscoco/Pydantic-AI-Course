from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")

result = agent.run_sync("Say hello to a new Pydantic AI student in one sentence.")
print(result.output)
