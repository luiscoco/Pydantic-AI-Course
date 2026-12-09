# Prompt #109 - injecting an httpx client
# Run prompt: "Which repository has more stars, pydantic/pydantic-ai or pydantic/pydantic, and by how many?"

import asyncio
from dataclasses import dataclass

import httpx
from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRetry, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class Deps:
    github: httpx.AsyncClient  # one client, created by the app, shared by every tool call


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions="Be brief.")


@agent.tool
async def repo_info(ctx: RunContext[Deps], repo: str) -> dict:
    """Stars, open issues and description of a public GitHub repository, given as owner/name."""
    print(f"  [tool] GET /repos/{repo}")
    r = await ctx.deps.github.get(f"/repos/{repo}")  # base_url and timeout come from the client
    if r.status_code == 404:
        raise ModelRetry(f"Repository {repo!r} not found. Use the form owner/name.")
    data = r.json()
    return {k: data[k] for k in ("full_name", "description", "stargazers_count", "open_issues_count")}


async def main() -> None:
    async with httpx.AsyncClient(base_url="https://api.github.com", timeout=10) as github:
        result = await agent.run(
            "Which repository has more stars, pydantic/pydantic-ai or pydantic/pydantic, and by how many?",
            deps=Deps(github=github),
        )
    print(result.output)


asyncio.run(main())
