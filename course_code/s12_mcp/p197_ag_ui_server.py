# Prompt #197 - exposing an agent with AGUIAdapter
# Run it in its own terminal, then run p197_ag_ui_client.py in a second terminal.

import uvicorn
from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.ui.ag_ui import AGUIAdapter
from starlette.applications import Starlette
from starlette.requests import Request
from starlette.routing import Route

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5",
              instructions="You are the assistant of a small bike shop. Answer in two short sentences.")


@agent.tool_plain
def check_stock(product: str) -> int:
    """Check how many units of a product are in stock."""
    return {"helmet": 4, "bell": 0}.get(product.lower().removesuffix("s"), 2)


async def run_agent(request: Request):
    # Reads the AG-UI request, runs the agent and streams AG-UI events back (server-sent events)
    return await AGUIAdapter.dispatch_request(request, agent=agent)


app = Starlette(routes=[Route("/", run_agent, methods=["POST"])])

if __name__ == "__main__":
    uvicorn.run(app, port=8002)
