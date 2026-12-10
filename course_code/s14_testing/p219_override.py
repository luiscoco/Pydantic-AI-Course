# Prompt #219 - agent.override(model=...)
# Run prompt: route_email("I want my money back!"), application code that has no model parameter

from pydantic_ai.models.test import TestModel

from p214_triage_agent import ORDERS, Deps, triage_agent


def route_email(email: str) -> str:
    """Application code: it runs the agent inside, and you cannot pass it a model."""
    triage = triage_agent.run_sync(email, deps=Deps(ORDERS)).output
    team = {"refund": "billing", "delivery": "logistics", "repair": "workshop"}.get(triage.category, "front desk")
    return f"{team} team" + (" (urgent)" if triage.urgent else "")


if __name__ == "__main__":
    fake = TestModel(custom_output_args={"category": "refund", "urgent": True, "reply": "Sorry!"})
    with triage_agent.override(model=fake):  # every run inside this block uses TestModel
        print("with override:   ", route_email("I want my money back!"))
        assert route_email("I want my money back!") == "billing team (urgent)"

    print("without override:", route_email("I want my money back!"))  # the real model again

    # override(deps=...) works the same way: the tools read the test data (TestModel asks for order "a")
    test_deps = Deps({"A": "lost in the post"})
    with triage_agent.override(model=TestModel(call_tools=["order_status"]), deps=test_deps):
        result = triage_agent.run_sync("Where is my order?", deps=Deps(ORDERS))
        print("tool returned:   ", [p.content for m in result.all_messages() for p in m.parts
                                    if p.part_kind == "tool-return" and p.tool_name == "order_status"])
