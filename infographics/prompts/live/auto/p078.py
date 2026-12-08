from pydantic import BaseModel
from pydantic_ai import Agent

class CityLocation(BaseModel):
    city: str
    country: str

schema = CityLocation.model_json_schema()   # sent to the LLM
print("required:", schema["required"])

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=CityLocation)
r = agent.run_sync("Where is Rome?")
reply = r.all_messages()[1].parts[-1]   # raw reply
print("model sent:", reply.content)
print(r.output)

