# Prompt #19 - Default values and Field()

from pydantic import BaseModel, Field


class Task(BaseModel):
    title: str                                     # required: no default
    done: bool = False                             # a simple default
    priority: int = Field(default=3)               # the same idea, written with Field()
    tags: list[str] = Field(default_factory=list)  # a NEW empty list for every task


first = Task(title="Write lecture 12")
second = Task(title="Record video", priority=1, tags=["video"])

print(first)
print(second)

first.tags.append("writing")
print("first.tags: ", first.tags)
print("second.tags:", second.tags)  # not affected: each task has its own list
