# Prompt #218 - scripting a tool call with FunctionModel
# Run prompt: "Where is order rc-1002?" with a script: first call order_status, then answer with its result

from pydantic_ai import ModelMessage, ModelResponse, ToolCallPart
from pydantic_ai.models.function import AgentInfo, FunctionModel

from p214_triage_agent import Deps, triage_agent


def script(messages: list[ModelMessage], info: AgentInfo) -> ModelResponse:
    last = messages[-1].parts[-1]
    if last.part_kind == "user-prompt":  # step 1: ask for the tool, with a lower-case order id
        return ModelResponse(parts=[ToolCallPart("order_status", {"order_id": "rc-1002"})])
    # step 2: the last part is now the tool's return; answer with it
    print(f"  the tool returned: {last.content!r}")
    reply = f"Your order is {last.content}."
    return ModelResponse(parts=[ToolCallPart(info.output_tools[0].name,
                                             {"category": "delivery", "urgent": False, "reply": reply})])


test_orders = {"RC-1002": "on its way"}  # the test's own data, through deps
result = triage_agent.run_sync("Where is order rc-1002?", deps=Deps(test_orders), model=FunctionModel(script))
print(result.output.reply)
assert result.output.reply == "Your order is on its way."  # the tool found the order despite the lower case
print(f"OK in {result.usage.requests} model requests")
