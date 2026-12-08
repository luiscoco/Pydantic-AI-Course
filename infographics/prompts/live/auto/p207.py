from pydantic_ai import capture_run_messages
from pydantic_ai.models.test import TestModel
from todo_app import agent

with capture_run_messages() as msgs:
    with agent.override(model=TestModel()):
        agent.run_sync("add milk")

for m in msgs:
    kinds = [type(p).__name__ for p in m.parts]
    print(type(m).__name__, kinds)
assert msgs[1].parts[0].tool_name == 'add_todo'

