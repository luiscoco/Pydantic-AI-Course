# Prompt #156 - UnexpectedModelBehavior
# Run prompt: "Where is my order A-1001?" with an output check that can never pass

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry, UnexpectedModelBehavior

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

ORDERS = {"ORD-55120": "shipped", "ORD-55121": "in the warehouse"}  # A-1001 is not here


class OrderStatus(BaseModel):
    order_id: str
    status: str


agent = Agent("anthropic:claude-haiku-5-5", output_type=OrderStatus)


@agent.output_validator
def known_order(order: OrderStatus) -> OrderStatus:
    print(f"  checking {order.order_id!r}")
    if order.order_id not in ORDERS:
        raise ModelRetry(f"Order {order.order_id!r} does not exist.")  # ask the model to try again
    return order


try:
    print(agent.run_sync("Where is my order A-1001?").output)
except UnexpectedModelBehavior as e:  # the model could not produce a valid answer in time
    print(f"{type(e).__name__}: {e}")
