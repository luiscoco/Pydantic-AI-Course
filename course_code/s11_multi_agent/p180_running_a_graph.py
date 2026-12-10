# Prompt #180 - running a graph
# No model call: the order graph of Prompt #179, drawn as a diagram and run step by step

from __future__ import annotations

import asyncio
from dataclasses import dataclass

from pydantic_graph import BaseNode, End, EndMarker, GraphBuilder, GraphRunContext

STOCK = {"lamp": 3, "sofa": 0}


@dataclass
class CheckStock(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> TakePayment | End[str]:
        if STOCK.get(self.item, 0) > 0:
            return TakePayment(self.item)
        return End(f"sorry, no {self.item} in stock")


@dataclass
class TakePayment(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> Ship:
        return Ship(self.item)


@dataclass
class Ship(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> End[str]:
        return End(f"{self.item} shipped")


builder = GraphBuilder(input_type=CheckStock, output_type=str)
builder.add_reachable(CheckStock)
builder.add(builder.edge_from(builder.start_node).to(CheckStock))
graph = builder.build()

print(graph.render())  # a Mermaid diagram: paste it into mermaid.live to see it


async def main() -> None:
    async with graph.iter(inputs=CheckStock("lamp")) as run:  # one step at a time
        async for event in run:
            if isinstance(event, EndMarker):
                print("end:", event.value)
            else:
                for task in event:  # the node(s) about to run
                    print("next:", task.inputs)


asyncio.run(main())
