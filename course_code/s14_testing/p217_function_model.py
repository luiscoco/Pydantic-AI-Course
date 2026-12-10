# Prompt #217 - FunctionModel
# Run prompts: "I want my money back!" / "Do you sell gloves?" answered by a Python function instead of Claude

from pydantic_ai import ModelMessage, ModelResponse, ToolCallPart
from pydantic_ai.models.function import AgentInfo, FunctionModel

from p214_triage_agent import ORDERS, Deps, triage_agent


def fake_model(messages: list[ModelMessage], info: AgentInfo) -> ModelResponse:
    """Called instead of the model: it receives the conversation and returns the model's response."""
    email = messages[-1].parts[-1].content  # the last part of the last request: the user's email
    print(f"  fake_model: {len(messages)} message(s), tools {[t.name for t in info.function_tools]}, "
          f"output tool {info.output_tools[0].name!r}")
    triage = {"category": "refund" if "money back" in email else "other",
              "urgent": email.endswith("!"), "reply": "Thank you, we will answer within a day."}
    return ModelResponse(parts=[ToolCallPart(info.output_tools[0].name, triage)])  # the structured output


for email in ["I want my money back!", "Do you sell gloves?"]:
    result = triage_agent.run_sync(email, deps=Deps(ORDERS), model=FunctionModel(fake_model))
    print(f"{email:<22} -> {result.output!r}")
