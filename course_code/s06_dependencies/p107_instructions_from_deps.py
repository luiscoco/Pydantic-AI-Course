# Prompt #107 - dynamic instructions that read ctx.deps
# Run prompt: "Hi! What can you do for me?" for two users

from dataclasses import dataclass

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class User:
    name: str
    language: str


agent = Agent("anthropic:claude-haiku-5-5", deps_type=User)


@agent.instructions
def about_the_user(ctx: RunContext[User]) -> str:
    # Runs at the start of every run, with that run's deps
    return (f"You are the assistant of a travel app. The user's name is {ctx.deps.name}. "
            f"Always answer in {ctx.deps.language}, in at most 25 words.")


for user in [User("Lucía", "Spanish"), User("Kenji", "Japanese")]:
    print(f"{user.name}: {agent.run_sync('Hi! What can you do for me?', deps=user).output}")
