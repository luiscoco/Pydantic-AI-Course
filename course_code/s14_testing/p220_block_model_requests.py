# Prompt #220 - blocking real model requests in tests
# Run prompt: route_email("I want my money back!") with real requests blocked, without and with override

from pydantic_ai import models
from pydantic_ai.models.test import TestModel

from p214_triage_agent import triage_agent
from p219_override import route_email

models.ALLOW_MODEL_REQUESTS = False  # from now on, any request to a real model raises an error

try:
    route_email("I want my money back!")  # a test that forgot the override
except RuntimeError as e:
    print(f"{type(e).__name__}: {e}")

with triage_agent.override(model=TestModel()):  # TestModel and FunctionModel are always allowed
    print("with TestModel:", route_email("I want my money back!"))
