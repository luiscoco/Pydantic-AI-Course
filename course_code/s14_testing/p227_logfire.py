# Prompt #227 - instrumenting Pydantic AI with Logfire
# Run prompt: "My order RC-1002 still hasn't arrived." with every step of the run traced

import logfire

from p214_triage_agent import ORDERS, Deps, triage_agent

logfire.configure(send_to_logfire="if-token-present", service_name="triage")  # no LOGFIRE_TOKEN: console only
logfire.instrument_pydantic_ai()  # trace every agent run, model request and tool call

with logfire.span("handle email {email_id}", email_id=42):  # your own span around the run
    result = triage_agent.run_sync("My order RC-1002 still hasn't arrived.", deps=Deps(ORDERS))
    logfire.info("triaged as {category}", category=result.output.category)
