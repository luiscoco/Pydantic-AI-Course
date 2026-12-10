# Prompt #163 - FallbackModel with two providers
# Run prompt: "What is the capital of Australia?" while Claude is "down" (a wrong API key)

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.models.fallback import FallbackModel
from pydantic_ai.providers.anthropic import AnthropicProvider

load_dotenv()  # reads ANTHROPIC_API_KEY and OPENAI_API_KEY from the .env file

# To simulate an outage, the first model gets a wrong key: every request to it fails
broken_claude = AnthropicModel("claude-haiku-5-5", provider=AnthropicProvider(api_key="sk-ant-wrong"))

model = FallbackModel(broken_claude, "openai:gpt-5.6-luna")  # try in order, move on when one fails
agent = Agent(model, instructions="Answer in one sentence.")

result = agent.run_sync("What is the capital of Australia?")
print(result.output)
print("answered by:", result.response.model_name)  # the failed attempt leaves no trace in the history
