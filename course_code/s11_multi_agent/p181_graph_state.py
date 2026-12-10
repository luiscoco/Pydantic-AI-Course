# Prompt #181 - graph state
# No model call: a number-guessing graph that keeps its guesses in shared state

from __future__ import annotations

from dataclasses import dataclass, field

from pydantic_graph import BaseNode, End, GraphBuilder, GraphRunContext

SECRET = 37


@dataclass
class Game:  # the state: one object that every node can read and change
    low: int = 1
    high: int = 100
    guesses: list[int] = field(default_factory=list)


@dataclass
class Guess(BaseNode[Game, None, int]):
    async def run(self, ctx: GraphRunContext[Game]) -> Check:
        guess = (ctx.state.low + ctx.state.high) // 2  # halfway between what we know
        ctx.state.guesses.append(guess)
        return Check(guess)


@dataclass
class Check(BaseNode[Game, None, int]):
    guess: int

    async def run(self, ctx: GraphRunContext[Game]) -> Guess | End[int]:
        if self.guess == SECRET:
            return End(len(ctx.state.guesses))
        if self.guess < SECRET:
            ctx.state.low = self.guess + 1
        else:
            ctx.state.high = self.guess - 1
        return Guess()


builder = GraphBuilder(state_type=Game, input_type=Guess, output_type=int)
builder.add_reachable(Guess)
builder.add(builder.edge_from(builder.start_node).to(Guess))
graph = builder.build()

game = Game()
tries = graph.run_sync(state=game, inputs=Guess())  # you create the state and pass it in
print(f"found {SECRET} in {tries} guesses: {game.guesses}")
print("final state:", game)
