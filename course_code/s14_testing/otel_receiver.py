# A tiny OpenTelemetry backend for Prompt #229: it receives traces over OTLP/HTTP and prints them.
# A stand-in for Jaeger, Grafana Tempo, Langfuse or Arize Phoenix. Run: python otel_receiver.py

import gzip

import uvicorn
from opentelemetry.proto.collector.trace.v1.trace_service_pb2 import (
    ExportTraceServiceRequest,
    ExportTraceServiceResponse,
)
from starlette.applications import Starlette
from starlette.requests import Request
from starlette.responses import Response
from starlette.routing import Route


async def receive_traces(request: Request) -> Response:
    body = await request.body()
    if request.headers.get("content-encoding") == "gzip":
        body = gzip.decompress(body)
    export = ExportTraceServiceRequest.FromString(body)  # OTLP is Protocol Buffers over HTTP
    for resource_spans in export.resource_spans:
        resource = {a.key: a.value.string_value for a in resource_spans.resource.attributes}
        for scope_spans in resource_spans.scope_spans:
            for span in scope_spans.spans:
                ms = (span.end_time_unix_nano - span.start_time_unix_nano) / 1e6
                print(f"[{resource['service.name']}] trace {span.trace_id.hex()[:8]}  {span.name:<28} {ms:>6.0f} ms",
                      flush=True)
    return Response(ExportTraceServiceResponse().SerializeToString(), media_type="application/x-protobuf")


app = Starlette(routes=[Route("/v1/traces", receive_traces, methods=["POST"])])

if __name__ == "__main__":
    print("Waiting for traces on http://localhost:4318/v1/traces", flush=True)
    uvicorn.run(app, port=4318, log_level="warning")
