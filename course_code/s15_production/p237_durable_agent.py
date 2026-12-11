# Prompt #237 - a durable agent with Temporal
# Run: temporal server start-dev, then "python p237_durable_agent.py worker" and "python p237_durable_agent.py start";
# the worker stops at step 3: start it again and the run continues where it stopped

import asyncio
import os
import sys
from datetime import timedelta
from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_ai.durable_exec.temporal import PydanticAIPlugin, PydanticAIWorkflow, TemporalDurability
from pydantic_ai.models.anthropic import AnthropicModel  # noqa: F401  loaded now, not inside a workflow (see below)
from temporalio import workflow
from temporalio.client import Client
from temporalio.worker import Worker

PROMPT = "Prepare a repair quote for a Volt 500 e-bike with a worn chain and squeaky brakes."
CRASH_FLAG = Path(__file__).with_name("crashed_once.flag")  # so the worker stops only the first time

agent = Agent(
    "anthropic:claude-haiku-5-5",
    name="quote_agent",  # durable agents need a stable name
    instructions=("You prepare repair quotes for Ridgeway Cycles. Call check_parts, then labour_time, then "
                  "reserve_slot, one tool per step, then write the quote in two sentences."),
    capabilities=[TemporalDurability(activity_config={"start_to_close_timeout": timedelta(seconds=30)})],
)


@agent.tool_plain
def check_parts(parts: list[str]) -> str:
    """Check the price and stock of the parts needed."""
    print("  step: check_parts", flush=True)
    return "chain 34 GBP, brake pads 18 GBP, all in stock"


@agent.tool_plain
def labour_time(jobs: list[str]) -> str:
    """Estimate the workshop time for the jobs."""
    print("  step: labour_time", flush=True)
    return "1.5 hours at 50 GBP per hour"


@agent.tool_plain
def reserve_slot() -> str:
    """Reserve the next free workshop slot."""
    if not CRASH_FLAG.exists():
        CRASH_FLAG.touch()
        print("  step: reserve_slot -> the worker process dies now", flush=True)
        os._exit(1)  # a real crash: no exception, no cleanup, the process is gone
    print("  step: reserve_slot", flush=True)
    return "Thursday 10:00, York"


@workflow.defn
class QuoteWorkflow(PydanticAIWorkflow):
    __pydantic_ai_agents__ = [agent]  # registers the agent's model and tool activities with the worker

    @workflow.run
    async def run(self, prompt: str) -> str:
        result = await agent.run(prompt)  # every model request and tool call becomes a recorded activity
        return result.output


async def run_worker() -> None:
    load_dotenv()  # the worker calls the model, so it needs the key
    client = await Client.connect("localhost:7233", plugins=[PydanticAIPlugin()])
    async with Worker(client, task_queue="quotes", workflows=[QuoteWorkflow]):
        print("worker running", flush=True)
        await asyncio.Event().wait()  # until Ctrl+C


async def start() -> None:
    client = await Client.connect("localhost:7233", plugins=[PydanticAIPlugin()])
    handle = await client.start_workflow(QuoteWorkflow.run, PROMPT, id="quote-volt-500", task_queue="quotes")
    print(await handle.result())  # waits, even if the worker dies and comes back
    print("\nworkflow history (each step is an activity, recorded when it completes):")
    async for event in handle.fetch_history_events():
        kind = event.WhichOneof("attributes")
        if kind == "activity_task_scheduled_event_attributes":
            step = event.activity_task_scheduled_event_attributes.activity_type.name.split("__")[-1]
        elif kind == "activity_task_started_event_attributes":
            attempt = event.activity_task_started_event_attributes.attempt
        elif kind == "activity_task_completed_event_attributes":
            print(f"  {step:<14} completed on attempt {attempt}")


if __name__ == "__main__":
    asyncio.run(run_worker() if sys.argv[1:] == ["worker"] else start())
