# Prompt #182 - an agent inside a graph node
# Run prompt: a slogan for a bike-repair shop, written and reviewed until the reviewer approves

from __future__ import annotations

from dataclasses import dataclass, field

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent
from pydantic_graph import BaseNode, End, GraphBuilder, GraphRunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class Review(BaseModel):
    approved: bool
    feedback: str


writer = Agent("anthropic:claude-haiku-5-5", instructions="Write one slogan. Reply with the slogan only.")
reviewer = Agent("anthropic:claude-haiku-5-5", output_type=Review, instructions=(
    "You are a strict marketing reviewer. Approve a slogan only if it has fewer than 8 words, contains "
    "the word 'Amsterdam' and a word about speed (fast, quick, minutes...). "
    "Give feedback in one short sentence."))


@dataclass
class SloganState:
    brief: str
    drafts: list[str] = field(default_factory=list)


@dataclass
class Write(BaseNode[SloganState, None, str]):
    feedback: str | None = None

    async def run(self, ctx: GraphRunContext[SloganState]) -> ReviewDraft:
        prompt = ctx.state.brief if self.feedback is None else (
            f"{ctx.state.brief}\nYour last slogan: {ctx.state.drafts[-1]}\nFeedback: {self.feedback}")
        slogan = (await writer.run(prompt)).output
        ctx.state.drafts.append(slogan)
        print(f"draft {len(ctx.state.drafts)}: {slogan}")
        return ReviewDraft(slogan)


@dataclass
class ReviewDraft(BaseNode[SloganState, None, str]):
    slogan: str

    async def run(self, ctx: GraphRunContext[SloganState]) -> Write | End[str]:
        review = (await reviewer.run(self.slogan)).output
        print(f"  review: {'approved' if review.approved else 'rejected'}: {review.feedback}")
        if review.approved or len(ctx.state.drafts) >= 4:  # stop after 4 drafts, approved or not
            return End(self.slogan)
        return Write(feedback=review.feedback)


builder = GraphBuilder(state_type=SloganState, input_type=Write, output_type=str)
builder.add_reachable(Write)
builder.add(builder.edge_from(builder.start_node).to(Write))
graph = builder.build()

state = SloganState(brief="A slogan for 'Pedal Fix', a bike repair shop in Amsterdam.")
print("final slogan:", graph.run_sync(state=state, inputs=Write()))
