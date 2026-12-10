# Prompt #179 - nodes and End
# No model call: an order workflow as a graph of nodes

from __future__ import annotations

from dataclasses import dataclass

from pydantic_graph import BaseNode, End, GraphBuilder, GraphRunContext

STOCK = {"lamp": 3, "sofa": 0}


@dataclass
class CheckStock(BaseNode[None, None, str]):  # a node is a dataclass with a run() method
    item: str

    async def run(self, ctx: GraphRunContext) -> TakePayment | End[str]:  # the return type = the edges
        print(f"  CheckStock({self.item!r})")
        if STOCK.get(self.item, 0) > 0:
            return TakePayment(self.item)
        return End(f"sorry, no {self.item} in stock")  # End stops the graph with a result


@dataclass
class TakePayment(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> Ship:
        print(f"  TakePayment({self.item!r})")
        return Ship(self.item)


@dataclass
class Ship(BaseNode[None, None, str]):
    item: str

    async def run(self, ctx: GraphRunContext) -> End[str]:
        print(f"  Ship({self.item!r})")
        return End(f"{self.item} shipped")


builder = GraphBuilder(input_type=CheckStock, output_type=str)
builder.add_reachable(CheckStock)  # finds TakePayment and Ship from the return types
builder.add(builder.edge_from(builder.start_node).to(CheckStock))  # the graph starts at CheckStock
graph = builder.build()

for item in ["lamp", "sofa"]:
    print(f"order: {item}")
    print("result:", graph.run_sync(inputs=CheckStock(item)))
