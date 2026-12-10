# Prompt #198 - a frontend that sends its state and receives the new one
# Start p198_state_server.py first. Run prompt: "I'm making pancakes tomorrow. Add what I still need."

import json
import uuid

import httpx

state = {"items": ["milk", "eggs"]}  # what the frontend shows right now
print("state before:", state)

run_input = {
    "threadId": "thread-1",
    "runId": str(uuid.uuid4()),
    "state": state,
    "messages": [{"id": "msg-1", "role": "user", "content": "I'm making pancakes tomorrow. Add what I still need."}],
}

with httpx.stream("POST", "http://localhost:8002/", json=run_input, timeout=60,
                  headers={"Accept": "text/event-stream"}) as response:
    for line in response.iter_lines():
        if line.startswith("data: "):
            event = json.loads(line[6:])
            if event["type"] == "STATE_SNAPSHOT":
                state = event["snapshot"]  # a real frontend would redraw the list here
                print("STATE_SNAPSHOT:", state)
            elif event["type"] == "TEXT_MESSAGE_CONTENT":
                print(event["delta"], end="", flush=True)

print("\nstate after:", state)
