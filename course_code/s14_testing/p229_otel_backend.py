# Prompt #229 - sending traces to another OpenTelemetry backend
# Run prompt: "My order RC-1002 still hasn't arrived." traced with the OpenTelemetry SDK, without Logfire

from opentelemetry import trace
from opentelemetry.exporter.otlp.proto.http.trace_exporter import OTLPSpanExporter
from opentelemetry.sdk.resources import Resource
from opentelemetry.sdk.trace import TracerProvider
from opentelemetry.sdk.trace.export import BatchSpanProcessor
from pydantic_ai import Agent

from p214_triage_agent import ORDERS, Deps, triage_agent

provider = TracerProvider(resource=Resource.create({"service.name": "triage"}))
# The endpoint comes from OTEL_EXPORTER_OTLP_ENDPOINT; the default is http://localhost:4318
provider.add_span_processor(BatchSpanProcessor(OTLPSpanExporter()))
trace.set_tracer_provider(provider)  # the global provider: Pydantic AI sends its spans here
Agent.instrument_all()  # instrument every agent, with no Logfire involved

result = triage_agent.run_sync("My order RC-1002 still hasn't arrived.", deps=Deps(ORDERS))
print(result.output.category, "-", result.output.reply)
provider.shutdown()  # send the spans still waiting in the batch before the program ends
