# Prompt #162 - respecting Retry-After headers
# Run prompt: "Say hello in one short sentence." while the server answers 429 with "Retry-After: 3" twice

import time

import httpx2
from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.models.anthropic import AnthropicModel
from pydantic_ai.providers.anthropic import AnthropicProvider
from pydantic_ai.retries import AsyncHTTPX2TenacityTransport, RetryConfig, wait_retry_after
from tenacity import retry_if_exception_type, stop_after_attempt

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder
start = time.perf_counter()


class BusyServer(httpx2.AsyncBaseTransport):
    """Answers the first `fail` requests with 429 and a Retry-After header, then lets requests through."""

    def __init__(self, fail: int):
        self.fail, self.real = fail, httpx2.AsyncHTTPTransport()

    async def handle_async_request(self, request: httpx2.Request) -> httpx2.Response:
        if self.fail > 0:
            self.fail -= 1
            print(f"  {time.perf_counter() - start:4.1f}s  429, Retry-After: 3")
            return httpx2.Response(429, headers={"retry-after": "3"}, json={"type": "error", "error": {
                "type": "rate_limit_error", "message": "Simulated rate limit"}})
        print(f"  {time.perf_counter() - start:4.1f}s  request sent to Anthropic")
        return await self.real.handle_async_request(request)


transport = AsyncHTTPX2TenacityTransport(
    RetryConfig(
        retry=retry_if_exception_type(httpx2.HTTPStatusError),  # retry on HTTP error statuses...
        wait=wait_retry_after(max_wait=60),  # ...waiting as long as Retry-After says (at most 60 s)
        stop=stop_after_attempt(5),  # ...and give up after 5 attempts
        reraise=True,
    ),
    wrapped=BusyServer(fail=2),
    validate_response=lambda r: r.raise_for_status() if r.status_code == 429 else None,
)
provider = AnthropicProvider(http_client=httpx2.AsyncClient(transport=transport))
agent = Agent(AnthropicModel("claude-haiku-5-5", provider=provider),
              model_settings={"max_retries": 0})  # the transport does the retrying, not the SDK

result = agent.run_sync("Say hello in one short sentence.")
print(f"  {time.perf_counter() - start:4.1f}s  answer: {result.output}")
