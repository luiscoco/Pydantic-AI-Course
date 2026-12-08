from pydantic import BaseModel, Field
from pydantic_ai import Agent

class JobPosting(BaseModel):
    title: str
    salary_min: int | None = Field(None, description="EUR/yr")
    salary_max: int | None = Field(None, description="EUR/yr")
    skills: list[str]
    remote: bool

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=JobPosting)
job = agent.run_sync(AD_TEXT).output
print(job.title, "|", job.salary_min, "-", job.salary_max)
print(job.skills, "| remote:", job.remote)
