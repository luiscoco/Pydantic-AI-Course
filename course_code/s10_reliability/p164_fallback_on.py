# Prompt #164 - choosing which errors trigger a fallback
# Run prompt: two FallbackModels with different fallback_on rules

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelHTTPError, ModelRateLimitError, OutputTokenLimitExceeded
from pydantic_ai.exceptions import ModelUnavailableError
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.models.fallback import FallbackModel
from pydantic_ai.providers.anthropic import AnthropicProvider

load_dotenv()  # reads ANTHROPIC_API_KEY and OPENAI_API_KEY from the .env file

question = "List the planets of the solar system with one fact about each."

# 1. Fall back only on temporary problems. A wrong API key is our bug: we want to see it, not hide it
broken_claude = AnthropicModel("claude-haiku-5-5", provider=AnthropicProvider(api_key="sk-ant-wrong"))
only_temporary = FallbackModel(broken_claude, "openai:gpt-5.6-luna",
                               fallback_on=(ModelRateLimitError, ModelUnavailableError))
try:
    Agent(only_temporary).run_sync(question)
except ModelHTTPError as e:
    print(f"1. no fallback: {type(e).__name__} (status {e.status_code})")

# 2. Also fall back when an answer is cut off by the token limit
short_claude = AnthropicModel("claude-haiku-5-5", settings={"max_tokens": 40})  # far too short
with_cutoff = FallbackModel(short_claude, "openai:gpt-5.6-luna",
                            fallback_on=(ModelRateLimitError, ModelUnavailableError, OutputTokenLimitExceeded))
result = Agent(with_cutoff).run_sync(question)
print(f"2. answered by {result.response.model_name}: {len(result.output)} characters, "
      f"finish reason {result.response.finish_reason!r}")
