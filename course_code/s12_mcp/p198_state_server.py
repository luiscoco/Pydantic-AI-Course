# Prompt #198 - sharing state with the frontend
# Run it in its own terminal, then run p198_state_client.py in a second terminal.

import uvicorn
from ag_ui.core import StateSnapshotEvent
from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, RunContext, ToolReturn
from pydantic_ai.ui import StateDeps
from pydantic_ai.ui.ag_ui import AGUIAdapter
from starlette.applications import Starlette
from starlette.requests import Request
from starlette.routing import Route

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class ShoppingList(BaseModel):  # the state that the frontend and the agent share
    items: list[str] = []


agent = Agent("anthropic:claude-haiku-5-5", deps_type=StateDeps[ShoppingList],
              instructions="You manage the user's shopping list. Check the list before you add items. "
                           "Answer in one short sentence.")


@agent.tool
def get_list(ctx: RunContext[StateDeps[ShoppingList]]) -> list[str]:
    """Get the items on the shopping list."""
    return list(ctx.deps.state.items)  # a copy of the state that the frontend sent


@agent.tool
def add_items(ctx: RunContext[StateDeps[ShoppingList]], items: list[str]) -> ToolReturn:
    """Add items to the shopping list."""
    new = [i for i in items if i not in ctx.deps.state.items]
    ctx.deps.state.items += new
    return ToolReturn(return_value=f"Added: {new}",
                      metadata=StateSnapshotEvent(snapshot=ctx.deps.state))  # the new state, for the frontend


async def run_agent(request: Request):
    # AGUIAdapter puts the state from the request into deps.state before the run starts
    return await AGUIAdapter.dispatch_request(request, agent=agent, deps=StateDeps(ShoppingList()))


app = Starlette(routes=[Route("/", run_agent, methods=["POST"])])

if __name__ == "__main__":
    uvicorn.run(app, port=8002)
