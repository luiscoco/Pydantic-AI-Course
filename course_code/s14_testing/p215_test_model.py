# Prompt #215 - TestModel
# Run prompt: "My order RC-1002 is late." with TestModel instead of Claude

import time

from pydantic_ai.models.test import TestModel

from p214_triage_agent import ORDERS, Deps, triage_agent

start = time.perf_counter()
result = triage_agent.run_sync("My order RC-1002 is late.", deps=Deps(ORDERS), model=TestModel())  # no API call
print(f"output:  {result.output!r}")
print(f"usage:   {result.usage}")
print(f"time:    {(time.perf_counter() - start) * 1000:.0f} ms")

# custom_output_args: choose the output, to test the code that uses it
model = TestModel(custom_output_args={"category": "refund", "urgent": True, "reply": "We are sorry."})
print(f"custom:  {triage_agent.run_sync('Refund please!', deps=Deps(ORDERS), model=model).output!r}")
