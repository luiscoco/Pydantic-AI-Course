# Prompt #158 - capture_run_messages for debugging
# Run prompt: the failing run of Prompt #156, with every message it exchanged printed

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent, ModelRetry, UnexpectedModelBehavior, capture_run_messages

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

ORDERS = {"ORD-55120": "shipped", "ORD-55121": "in the warehouse"}


class OrderStatus(BaseModel):
    order_id: str
    status: str


agent = Agent("anthropic:claude-haiku-5-5", output_type=OrderStatus)


@agent.output_validator
def known_order(order: OrderStatus) -> OrderStatus:
    if order.order_id not in ORDERS:
        raise ModelRetry(f"Order {order.order_id!r} does not exist.")
    return order


with capture_run_messages() as messages:  # filled in while the run happens, even if it fails
    try:
        agent.run_sync("Where is my order A-1001?")
    except UnexpectedModelBehavior as e:
        print(f"run failed: {e}\n")

for i, msg in enumerate(messages, 1):  # every message of the run, up to the failure
    for part in msg.parts:
        if part.part_kind == "tool-call":
            detail = f"{part.tool_name}({part.args_as_dict()})"
        elif part.part_kind == "retry-feedback":
            detail = f"{part.content}  <- your validator's ModelRetry"
        else:
            detail = str(part.content)[:60]
        print(f"{i}. {type(msg).__name__:<14} {part.part_kind:<15} {detail}")
