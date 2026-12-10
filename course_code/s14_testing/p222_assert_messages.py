# Prompt #222 - asserting on messages
# Run: pytest course_code/s14_testing/p222_assert_messages.py -v (what the agent sent and received in a run)

from pydantic_ai import models
from pydantic_ai.models.test import TestModel

from p214_triage_agent import Deps, triage_agent

models.ALLOW_MODEL_REQUESTS = False


def test_order_lookup_messages():
    with triage_agent.override(model=TestModel(call_tools=["order_status"])):
        result = triage_agent.run_sync("Where is my order?", deps=Deps({"A": "delivered"}))
    messages = result.all_messages()
    assert [m.kind for m in messages] == ["request", "response", "request", "response", "request"]

    first = messages[0]  # 1. the request: instructions and the user prompt
    assert "Ridgeway Cycles" in first.instructions
    assert first.parts[0].content == "Where is my order?"

    call = messages[1].parts[0]  # 2. the model asked for the tool
    assert (call.tool_name, call.args) == ("order_status", {"order_id": "a"})

    returned = messages[2].parts[0]  # 3. the tool answered from the test's deps
    assert (returned.tool_name, returned.content) == ("order_status", "delivered")

    assert messages[3].parts[0].tool_name == "final_result"  # 4. the structured output


def test_unknown_order_message():
    with triage_agent.override(model=TestModel(call_tools=["order_status"])):
        result = triage_agent.run_sync("Where is my order?", deps=Deps({}))
    returns = [p.content for m in result.all_messages() for p in m.parts if p.part_kind == "tool-return"]
    assert returns[0] == "There is no order a."
