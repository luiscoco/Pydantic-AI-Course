# Prompt #157 - ModelHTTPError
# Run prompt: "Say hi in three words." three times: a wrong model name, a wrong API key, and a correct agent

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelHTTPError
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.providers.anthropic import AnthropicProvider

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agents = {
    "wrong model name": Agent("anthropic:claude-haiku-9-9"),
    "wrong API key": Agent(AnthropicModel("claude-haiku-5-5", provider=AnthropicProvider(api_key="sk-ant-wrong"))),
    "all correct": Agent("anthropic:claude-haiku-5-5"),
}

for label, agent in agents.items():
    try:
        print(f"{label:<17} OK: {agent.run_sync('Say hi in three words.').output}")
    except ModelHTTPError as e:  # the provider answered with an HTTP error status
        print(f"{label:<17} {type(e).__name__}  status={e.status_code}  model={e.model_name}")
        print(f"{'':<17} provider says: {e.body['error']['message']}")  # the response body, as a dict
