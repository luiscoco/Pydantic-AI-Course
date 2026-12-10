# Prompt #221 - a pytest fixture for an agent
# Run: pytest course_code/s14_testing/p221_test_fixture.py -v (route_email for four triage results, no real model)

import pytest
from pydantic_ai import models
from pydantic_ai.models.test import TestModel

from p214_triage_agent import triage_agent
from p219_override import route_email

models.ALLOW_MODEL_REQUESTS = False  # no test in this file may call a real model


@pytest.fixture
def fake_model():
    """Replace the agent's model with TestModel for one test, and give the test the model to configure."""
    model = TestModel(call_tools=[])
    with triage_agent.override(model=model):
        yield model  # the test runs here; the override ends after it


@pytest.mark.parametrize("category, urgent, team", [
    ("refund", True, "billing team (urgent)"),
    ("delivery", False, "logistics team"),
    ("repair", False, "workshop team"),
    ("other", False, "front desk team"),
])
def test_route_email(fake_model, category, urgent, team):
    fake_model.custom_output_args = {"category": category, "urgent": urgent, "reply": "OK"}
    assert route_email("any email") == team
