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
