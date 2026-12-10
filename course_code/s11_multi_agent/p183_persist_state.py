# Prompt #183 - persisting graph state
# Run prompt: a three-step article pipeline that "crashes" after step 1 and resumes from a JSON file

from __future__ import annotations

import asyncio
import json
from dataclasses import asdict, dataclass
from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent
from pydantic_graph import BaseNode, End, EndMarker, GraphBuilder, GraphRunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

SAVE_FILE = Path(__file__).parent / "pipeline_state.json"
writer = Agent("anthropic:claude-haiku-5-5")


@dataclass
class Article:  # the state: everything the pipeline has produced so far
    topic: str
    outline: str = ""
    draft: str = ""


@dataclass
class MakeOutline(BaseNode[Article, None, str]):
    async def run(self, ctx: GraphRunContext[Article]) -> WriteDraft:
        ctx.state.outline = (await writer.run(f"A 3-point outline about: {ctx.state.topic}. Points only.")).output
        return WriteDraft()


@dataclass
class WriteDraft(BaseNode[Article, None, str]):
    async def run(self, ctx: GraphRunContext[Article]) -> MakeTitle:
        ctx.state.draft = (await writer.run(f"Write 60 words following this outline:\n{ctx.state.outline}")).output
        return MakeTitle()


@dataclass
class MakeTitle(BaseNode[Article, None, str]):
    async def run(self, ctx: GraphRunContext[Article]) -> End[str]:
        title = (await writer.run(f"A title of at most 6 words for:\n{ctx.state.draft}\nTitle only.")).output
        return End(title)


NODES = {cls.__name__: cls for cls in (MakeOutline, WriteDraft, MakeTitle)}
builder = GraphBuilder(state_type=Article, input_type=MakeOutline | WriteDraft | MakeTitle, output_type=str)
builder.add_reachable(MakeOutline)
start = builder.decision()  # the graph can start at ANY node: that is what makes resuming possible
for node_type in NODES.values():
    start = start.branch(builder.match_node(node_type))
builder.add(builder.edge_from(builder.start_node).to(start))
graph = builder.build()


async def run(state: Article, first: BaseNode, crash_after: str | None = None) -> None:
    async with graph.iter(state=state, inputs=first) as graph_run:
        async for event in graph_run:
            if isinstance(event, EndMarker):
                print(f"  done. title: {event.value}")
                SAVE_FILE.unlink(missing_ok=True)
                return
            if event[0].node_id not in NODES:  # skip the start decision: only real nodes are saved
                continue
            next_node = event[0].inputs
            # Save after every step: the state, and the node that runs next
            SAVE_FILE.write_text(json.dumps({"state": asdict(state), "next": type(next_node).__name__}))
            print(f"  saved: next is {type(next_node).__name__}")
            if type(next_node).__name__ == crash_after:
                print("  *** crash! ***")
                return


print("run 1:")
asyncio.run(run(Article(topic="why cities plant trees"), MakeOutline(), crash_after="WriteDraft"))

print("run 2, from the file:")
saved = json.loads(SAVE_FILE.read_text())
state = Article(**saved["state"])
print(f"  outline already done: {state.outline[:60]!r}...")
asyncio.run(run(state, NODES[saved["next"]]()))
