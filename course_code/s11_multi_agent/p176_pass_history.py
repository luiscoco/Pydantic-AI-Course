# Prompt #176 - passing message history between agents
# Run prompt: a chat with a receptionist agent, continued by a specialist that knows the whole chat

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

receptionist = Agent("anthropic:claude-haiku-5-5",
                     instructions="You are a hotel receptionist. Answer in one sentence.")
concierge = Agent("anthropic:claude-haiku-5-5",
                  instructions="You are the hotel concierge, expert in local tours. Answer in two sentences.")

history = []
for question in ["Hi, I'm Priya, room 412. I'm here until Sunday with my two kids.",
                 "Can someone help me book a boat tour?"]:
    result = receptionist.run_sync(question, message_history=history)
    history = result.all_messages()
    print(f"guest:        {question}\nreceptionist: {result.output}\n")

# Hand-off: the concierge continues the SAME conversation, with its own instructions
question = "Which tour would you suggest for us, and on which day?"
result = concierge.run_sync(question, message_history=history)
print(f"guest:        {question}\nconcierge:    {result.output}")
