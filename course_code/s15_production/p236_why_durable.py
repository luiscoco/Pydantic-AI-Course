# Prompt #236 - why durable execution
# Run prompt: "Prepare a repair quote for a Volt 500 e-bike with a worn chain and squeaky brakes." with a crash at step 3

from dotenv import load_dotenv
from pydantic_ai import Agent, capture_run_messages

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions=(
    "You prepare repair quotes for Ridgeway Cycles. Call check_parts, then labour_time, then reserve_slot, "
    "one tool per step, then write the quote in two sentences."))
crash = {"armed": True}  # simulates the server being restarted in the middle of a run


@agent.tool_plain
def check_parts(parts: list[str]) -> str:
    """Check the price and stock of the parts needed."""
    return "chain 34 GBP, brake pads 18 GBP, all in stock"


@agent.tool_plain
def labour_time(jobs: list[str]) -> str:
    """Estimate the workshop time for the jobs."""
    return "1.5 hours at 50 GBP per hour"


@agent.tool_plain
def reserve_slot() -> str:
    """Reserve the next free workshop slot."""
    if crash["armed"]:
        crash["armed"] = False
        raise SystemExit("server restarted")  # in real life: a deploy, a crash, a lost connection
    return "Thursday 10:00, York"


prompt = "Prepare a repair quote for a Volt 500 e-bike with a worn chain and squeaky brakes."
spent = []
for attempt in (1, 2):
    with capture_run_messages() as messages:  # what the run did before it stopped
        try:
            result = agent.run_sync(prompt)
            print(f"attempt {attempt}: {result.output}")
        except SystemExit as e:
            print(f"attempt {attempt}: stopped ({e})")
    requests = sum(m.kind == "response" for m in messages)
    tools = [p.tool_name for m in messages for p in m.parts if p.part_kind == "tool-call"]
    tokens = sum(m.usage.input_tokens + m.usage.output_tokens for m in messages if m.kind == "response")
    spent.append(requests)
    print(f"  {requests} model requests, {tokens} tokens, tools called: {tools}")
print(f"\n{sum(spent)} model requests in total for a run that needs {spent[-1]}: "
      f"the {spent[0]} of attempt 1 were paid for and repeated.")
