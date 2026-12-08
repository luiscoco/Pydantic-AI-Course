from pydantic import BaseModel
from pydantic_ai import Agent
from pydantic_ai.models.function import FunctionModel
from pydantic_ai.messages import ModelResponse, ToolCallPart
class City(BaseModel):
    city: str
    country: str
tries = [{"city": "Rome"},                    # bad
         {"city": "Rome", "country": "IT"}]   # fixed
def fake(messages, info):                     # a fake LLM
    args = tries.pop(0)
    print("model sends:", args)
    call = ToolCallPart("final_result", args)
    return ModelResponse(parts=[call])
agent = Agent(FunctionModel(fake), output_type=City)
print(agent.run_sync("Where is Rome?").output)

