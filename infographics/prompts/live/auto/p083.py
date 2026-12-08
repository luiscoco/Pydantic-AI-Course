from pydantic import BaseModel
from pydantic_ai import Agent

class Box(BaseModel):
    width: int
    height: int
    depth: int
    units: str

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=Box | str,
              instructions="Extract a box size. If anything "
                           "is missing, ask the user for it.")
for q in ["Box 10x20x30 cm", "A box 10 wide"]:
    out = agent.run_sync(q).output
    print("BOX:" if isinstance(out, Box) else "ASK:", out)

