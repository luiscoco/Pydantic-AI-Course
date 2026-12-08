from dataclasses import dataclass
from pydantic_ai import Agent, RunContext
@dataclass
class User:
    name: str
    language: str

agent = Agent("anthropic:claude-haiku-5-5", deps_type=User)

@agent.instructions
def greet(ctx: RunContext[User]) -> str:
    u = ctx.deps
    return f"Greet {u.name} warmly. Reply in {u.language}."
users = [User("Lucía", "Spanish"), User("Kenji", "Japanese")]
for u in users:
    print(agent.run_sync("Hello!", deps=u).output)

