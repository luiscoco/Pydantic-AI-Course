# Prompt #228 - reading a trace
# Run prompt: "My order RC-1002 still hasn't arrived." with the spans kept in memory and printed as a tree

import json
from collections import defaultdict

import logfire
from opentelemetry.sdk.trace.export import SimpleSpanProcessor
from opentelemetry.sdk.trace.export.in_memory_span_exporter import InMemorySpanExporter

from p214_triage_agent import ORDERS, Deps, triage_agent

memory = InMemorySpanExporter()  # keeps finished spans in a list, instead of sending them anywhere
logfire.configure(send_to_logfire=False, console=False, additional_span_processors=[SimpleSpanProcessor(memory)])
logfire.instrument_pydantic_ai()

triage_agent.run_sync("My order RC-1002 still hasn't arrived.", deps=Deps(ORDERS))

spans = memory.get_finished_spans()
children = defaultdict(list)  # span id -> child spans: the tree you see in the Logfire UI
for span in spans:
    children[span.parent.span_id if span.parent else None].append(span)


def details(a) -> str:  # a few of the attributes Pydantic AI records on each span
    match a.get("gen_ai.operation.name"):
        case "invoke_agent":
            return f"total tokens in={a['gen_ai.aggregated_usage.input_tokens']} " \
                   f"out={a['gen_ai.aggregated_usage.output_tokens']}"
        case "chat" if "operation.cost" in a:
            return f"tokens in={a['gen_ai.usage.input_tokens']} out={a['gen_ai.usage.output_tokens']} " \
                   f"cost=${a['operation.cost']:.5f}"
        case "execute_tool":
            return f"{a['gen_ai.tool.call.arguments']} -> {a['gen_ai.tool.call.result'][:17]!r}"
    return ""


def show(span, depth=0):
    ms = (span.end_time - span.start_time) / 1e6  # times are in nanoseconds
    print(f"{'  ' * depth}{span.name:<{30 - 2 * depth}} {ms:>5.0f} ms  {details(span.attributes)}")
    for child in sorted(children[span.context.span_id], key=lambda s: s.start_time):
        show(child, depth + 1)


for root in children[None]:
    show(root)
    print("\nfinal_result:", json.loads(root.attributes["final_result"]))
