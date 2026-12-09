# Prompt #47 - model and provider objects
# Run prompt: "Name one famous bridge. One word."

import os

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.models.openai import OpenAIChatModel
from pydantic_ai.providers.anthropic import AnthropicProvider
from pydantic_ai.providers.openai import OpenAIProvider

load_dotenv()  # reads ANTHROPIC_API_KEY and OPENAI_API_KEY from the .env file

# The model object says which API format to use; the provider says where and with which key
claude = AnthropicModel("claude-haiku-5-5",
                        provider=AnthropicProvider(api_key=os.environ["ANTHROPIC_API_KEY"]))
gpt = OpenAIChatModel("gpt-5.6-luna",
                      provider=OpenAIProvider(api_key=os.environ["OPENAI_API_KEY"]))

for model in (claude, gpt):
    result = Agent(model).run_sync("Name one famous bridge. One word.")
    response = result.all_messages()[-1]
    print(f"{type(model).__name__:<16} {response.provider_name:<10} {response.model_name:<18} -> {result.output}")
