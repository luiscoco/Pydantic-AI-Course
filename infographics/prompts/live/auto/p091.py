from pydantic import BaseModel, field_validator
class City(BaseModel):          # stand-in: a check the model can never pass
    name: str
    @field_validator("name")
    @classmethod
    def never(cls, v):
        raise ValueError("this demo rejects every answer")
messy_text = "big city in spain, madrid i think, ~3.3M ppl"
from pydantic_ai import Agent, UnexpectedModelBehavior

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=City,
              retries={"output": 3})
try:
    print(agent.run_sync(messy_text).output)
except UnexpectedModelBehavior as e:
    print("Gave up:", e)

