# Prompt #245 - capstone agents and output
# Run: a three-turn booking in one conversation, then a complaint in another

from dotenv import load_dotenv
from pydantic_ai import ModelRetry, RunContext

from p242_models import ChatReply
from p243_architecture import Deps, Settings, build_agent
from p244_tools import create_db, get_booking, workshop_tools

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = build_agent(Settings().model, [workshop_tools])


@agent.output_validator
def booking_is_real(ctx: RunContext[Deps], reply: ChatReply) -> ChatReply:
    if reply.booking_id and get_booking(ctx.deps.db, reply.booking_id) is None:  # as in lecture 101
        raise ModelRetry(f"There is no booking {reply.booking_id}. Only give the id that book returned.")
    if reply.booking_id and reply.handoff:
        raise ModelRetry("Do not book when the conversation is handed to a colleague.")
    return reply


def tools_used(result) -> list[str]:
    return [p.tool_name for m in result.new_messages() for p in m.parts
            if p.part_kind == "tool-call" and p.tool_name != "final_result"]


if __name__ == "__main__":
    deps = Deps(db=create_db())  # a fresh database in memory, with today's date
    conversations = [
        ["Hi, my e-bike needs a service. Can I bring it to Leeds next Tuesday?",
         "OK, York then. The earliest slot that day, please. I'm Ana Silva and it's a Volt 500.",
         "Yes, please book it."],
        ["You replaced my brake pads last week and the brakes failed on a hill. I fell off. I want my money back!"],
    ]
    for messages in conversations:
        history = []
        for message in messages:
            result = agent.run_sync(message, deps=deps, message_history=history)
            history = result.all_messages()
            out = result.output
            print(f"> {message}\n  tools {tools_used(result)}  booking_id={out.booking_id}  handoff={out.handoff}")
            print(f"  {out.reply}\n")
    print("in the database:", get_booking(deps.db, "BK-0001"))
