# Prompt #196 - calling an A2A agent
# Start p195_a2a_server.py first. Run prompts: "Can you send me the report tomorrow?" / "Now make it formal."

import asyncio
import uuid

from fasta2a.client import A2AClient
from fasta2a.schema import Message, Part


async def ask(client: A2AClient, text: str, context_id: str) -> None:
    message = Message(role="user", parts=[Part(text=text)], message_id=str(uuid.uuid4()),
                      context_id=context_id)  # same context_id = same conversation
    task = (await client.send_message(message))["result"]["task"]  # the server answers with a task at once
    print(f"> {text}\n  task {task['id'][:8]}: {task['status']['state']}")

    while task["status"]["state"] not in ("completed", "failed"):  # the agent works in the background
        await asyncio.sleep(0.5)
        task = (await client.get_task(task["id"]))["result"]
    print(f"  task {task['id'][:8]}: {task['status']['state']} -> {task['artifacts'][-1]['parts'][0]['text']}")


async def main():
    # Discovery: every A2A server publishes an agent card at a well-known URL
    client = A2AClient("http://localhost:8001", fetch_card=True)
    card = client.agent_card
    print(f"agent card: {card['name']} - {card['description']} (version {card['version']})")

    context_id = str(uuid.uuid4())
    await ask(client, "Can you send me the report tomorrow?", context_id)
    await ask(client, "Now make it formal.", context_id)


asyncio.run(main())
