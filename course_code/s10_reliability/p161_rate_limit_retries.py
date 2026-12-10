# Prompt #161 - retrying on rate limits
# Run prompt: "Say hello in one short sentence." while the first two requests get a (simulated) 429

import time

import httpx2
from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRateLimitError
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.providers.anthropic import AnthropicProvider

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder
start = time.perf_counter()


class BusyServer(httpx2.AsyncBaseTransport):
    """Answers the first `fail` requests with 429 Too Many Requests, then lets requests through."""

    def __init__(self, fail: int):
        self.fail, self.real = fail, httpx2.AsyncHTTPTransport()

    async def handle_async_request(self, request: httpx2.Request) -> httpx2.Response:
        if self.fail > 0:
            self.fail -= 1
            print(f"  {time.perf_counter() - start:4.1f}s  429 Too Many Requests")
            return httpx2.Response(429, json={"type": "error", "error": {
                "type": "rate_limit_error", "message": "Simulated rate limit"}})
        print(f"  {time.perf_counter() - start:4.1f}s  request sent to Anthropic")
        return await self.real.handle_async_request(request)


def make_agent(fail: int) -> Agent:
    provider = AnthropicProvider(http_client=httpx2.AsyncClient(transport=BusyServer(fail)))
    return Agent(AnthropicModel("claude-haiku-5-5", provider=provider))


for max_retries in [2, 0]:  # 2 is the SDK's default
    start = time.perf_counter()
    print(f"max_retries={max_retries}")
    try:
        result = make_agent(fail=2).run_sync("Say hello in one short sentence.",
                                             model_settings={"max_retries": max_retries})
        print("  ->", result.output)
    except ModelRateLimitError as e:
        print(f"  -> {type(e).__name__}: status {e.status_code}")
