from pydantic import BaseModel
from pydantic_ai import Agent

class Success(BaseModel):
    sql: str
class Failure(BaseModel):
    reason: str

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=[Success, Failure],
              instructions="Write SQL for table sales(day, "
                           "total), or explain why not.")
match agent.run_sync("Weather forecast for Madrid").output:
    case Success(sql=sql): print("SQL:", sql)
    case Failure(reason=why): print("Failure:", why)

