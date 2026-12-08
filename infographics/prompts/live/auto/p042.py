from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

@agent.tool_plain
def roll_dice() -> int:
    return 4

result = agent.run_sync("Roll a die")
for m in result.all_messages():
    print(m.kind, [p.part_kind for p in m.parts])

