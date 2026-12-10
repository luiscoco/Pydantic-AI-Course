# Prompt #184 - the planner agent
# Run prompt: "Is it worth switching from pip to uv for Python projects?"

from dotenv import load_dotenv
from pydantic import BaseModel, Field
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class ResearchPlan(BaseModel):
    goal: str = Field(description="What the final report must answer, in one sentence")
    questions: list[str] = Field(min_length=2, max_length=3,
                                 description="Independent questions of at most 15 words, each answerable by one web search")


planner = Agent("anthropic:claude-haiku-5-5", output_type=ResearchPlan, instructions=(
    "You plan research for a team. Split the topic into 2 or 3 independent questions "
    "that can be researched at the same time."))

if __name__ == "__main__":  # runs only when you start this file, not when p187 imports it
    plan = planner.run_sync("Is it worth switching from pip to uv for Python projects?").output
    print("goal:", plan.goal)
    for i, q in enumerate(plan.questions, 1):
        print(f"  {i}. {q}")
