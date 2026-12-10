# Prompt #197 - a tiny AG-UI "frontend" in the terminal
# Start p197_ag_ui_server.py first. Run prompt: "Do you have helmets and bells?"

import json
import uuid

import httpx

run_input = {  # what a web frontend (for example CopilotKit) sends on every run
    "threadId": "thread-1",
    "runId": str(uuid.uuid4()),
    "messages": [{"id": "msg-1", "role": "user", "content": "Do you have helmets and bells?"}],
}

with httpx.stream("POST", "http://localhost:8002/", json=run_input, timeout=60,
                  headers={"Accept": "text/event-stream"}) as response:
    for line in response.iter_lines():
        if not line.startswith("data: "):
            continue
        event = json.loads(line[6:])  # one AG-UI event per server-sent event
        kind = event["type"]
        if kind in ("TEXT_MESSAGE_CONTENT", "TOOL_CALL_ARGS"):
            print(event["delta"], end="", flush=True)  # the answer (or tool arguments), piece by piece
        elif kind == "TOOL_CALL_START":
            print(f"[{kind}] {event['toolCallName']} ", end="")
        elif kind == "TOOL_CALL_RESULT":
            print(f"[{kind}] {event['content']}")
        elif kind in ("TEXT_MESSAGE_START", "TOOL_CALL_END"):
            print(f" [{kind}]" if kind == "TOOL_CALL_END" else f"[{kind}]")
        elif kind == "TEXT_MESSAGE_END":
            print(f"\n[{kind}]")
        else:
            print(f"[{kind}]")
