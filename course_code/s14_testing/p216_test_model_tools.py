# Prompt #216 - TestModel calling all tools
# Run prompt: "Hi" with TestModel, then a look at the tool calls and the tool schemas

from pydantic_ai.models.test import TestModel

from p214_triage_agent import ORDERS, Deps, triage_agent

model = TestModel()  # call_tools="all" by default: every tool is called once, with valid arguments
result = triage_agent.run_sync("Hi", deps=Deps(ORDERS), model=model)

for message in result.all_messages():
    for part in message.parts:
        if part.part_kind == "tool-call":
            print(f"call    {part.tool_name}({part.args})")
        elif part.part_kind == "tool-return":
            print(f"return  {part.tool_name} -> {part.content!r}")

print("\nWhat the model was offered:")
for tool in model.last_model_request_parameters.function_tools:  # the schemas sent to a real model
    print(f"  {tool.name}: {tool.description!r}  {tool.parameters_json_schema['properties']}")

only_policy = TestModel(call_tools=["shop_policy"])  # call only the tools you name
result = triage_agent.run_sync("Hi", deps=Deps(ORDERS), model=only_policy)
print("\ncall_tools=['shop_policy'] ->", [p.tool_name for m in result.all_messages() for p in m.parts
                                          if p.part_kind == "tool-call"])
