from pydantic import BaseModel, Field
from pydantic_ai import Agent, ModelRetry
DOCS = {"password.md": "To reset your password, open Settings, then Security, and click Reset password. We email you a link.",
        "security.md": "Reset links expire in 1 h. Never share them."}
class Source(BaseModel):
    file: str
    quote: str = Field(description="exact sentence used")

class Answer(BaseModel):
    text: str
    sources: list[Source]

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=Answer)   # + search_docs (#239)
@agent.output_validator
def real_sources(ans: Answer) -> Answer:
    for s in ans.sources:
        if s.file not in DOCS:
            raise ModelRetry(f"{s.file} does not exist.")
    return ans
@agent.tool_plain
def search_docs(query: str) -> dict[str, str]:
    """Search the help docs. Returns file name -> text."""
    return DOCS

ans = agent.run_sync("How do I reset my password? One sentence.").output
print(ans.text)
for s in ans.sources:
    print("-", s.file + ":", repr(s.quote))
