from pydantic_ai import Agent

M = "anthropic:claude-haiku-5-5"
TESTS = ["What is a list?", "Explain loops",
         "What is a dict?"]
V1 = "You are a Python tutor."
V2 = V1 + " Answer in max 2 sentences."   # one change

def run(instr: str) -> list[str]:
    agent = Agent(M, instructions=instr)
    return [agent.run_sync(q).output for q in TESTS]

for q, a, b in zip(TESTS, run(V1), run(V2)):
    print(f"{q:16} v1={len(a):4} v2={len(b):4} chars")

