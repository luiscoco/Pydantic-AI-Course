# Prompt #248 - capstone tests with TestModel
# Run: pytest course_code\s15_production\capstone\p248_tests.py -v (no API key, no real model)

import pytest
from fastapi.testclient import TestClient
from pydantic_ai import ModelMessage, ModelResponse, ToolCallPart, models
from pydantic_ai.models.function import AgentInfo, FunctionModel
from pydantic_ai.models.test import TestModel

from p243_architecture import Settings
from p244_tools import create_booking, create_db, find_free_slots
from p245_agent import agent
from p246_api import create_app
from p247_memory import SQLiteStore

models.ALLOW_MODEL_REQUESTS = False  # lecture 106


@pytest.fixture
def db():
    return create_db(":memory:")  # a fresh database for every test


@pytest.fixture
def client(db):
    return TestClient(create_app(Settings(), db))  # calls the app directly, no server needed


def first_slot(db, workshop):
    return db.execute("SELECT id FROM slots WHERE workshop = ? ORDER BY start", (workshop,)).fetchone()[0]


# 1. The business rules, as plain functions
def test_ebike_service_only_in_york(db):
    with pytest.raises(ValueError, match="only done in York"):
        create_booking(db, first_slot(db, "Leeds"), "Ana", "Volt 500", "e-bike service")


def test_slot_cannot_be_booked_twice(db):
    slot_id = first_slot(db, "York")
    create_booking(db, slot_id, "Ana", "Volt 500", "brake repair")
    with pytest.raises(ValueError, match="already booked"):
        create_booking(db, slot_id, "Tom", "Trail", "brake repair")


# 2. The API, with a fake model
def test_invalid_request_is_rejected(client):
    response = client.post("/chat", json={"session_id": "x", "message": "Hi"})
    assert response.status_code == 422


def test_chat_returns_reply(client):
    with agent.override(model=TestModel(call_tools=[], custom_output_args={"reply": "Hello!"})):
        response = client.post("/chat", json={"session_id": "test-0001", "message": "Hi"})
    assert response.json() == {"reply": "Hello!", "booking": None, "handoff": False}


def booking_script(messages: list[ModelMessage], info: AgentInfo) -> ModelResponse:
    """find_slots in York, book the first slot, then reply with the booking id."""
    last = messages[-1].parts[-1]
    if last.part_kind == "user-prompt":
        return ModelResponse(parts=[ToolCallPart("find_slots", {"workshop": "York"})])
    if last.tool_name == "find_slots":
        args = {"slot_id": last.content[0].id, "customer_name": "Ana Silva", "bike": "Volt 500",
                "service": "e-bike service"}
        return ModelResponse(parts=[ToolCallPart("book", args)])
    return ModelResponse(parts=[ToolCallPart(info.output_tools[0].name,
                                             {"reply": "Booked.", "booking_id": last.content.id})])


def test_booking_through_the_api(client):
    with agent.override(model=FunctionModel(booking_script)):
        response = client.post("/chat", json={"session_id": "test-0002", "message": "Book me in"})
    booking = response.json()["booking"]
    assert (booking["id"], booking["price_gbp"], booking["slot"]["workshop"]) == ("BK-0001", 149, "York")
    assert client.get("/bookings/BK-0001").status_code == 200


def test_invented_booking_id_is_rejected(client):
    replies = iter([{"reply": "Booked!", "booking_id": "BK-0042"}, {"reply": "Sorry, not booked yet."}])

    def liar(messages: list[ModelMessage], info: AgentInfo) -> ModelResponse:
        return ModelResponse(parts=[ToolCallPart(info.output_tools[0].name, next(replies))])

    with agent.override(model=FunctionModel(liar)):
        response = client.post("/chat", json={"session_id": "test-0003", "message": "Book me in"})
    assert response.json()["booking"] is None  # the validator sent the first answer back


# 3. Memory survives a restart
def test_history_survives_restart(tmp_path):
    path = str(tmp_path / "workshop.db")

    def count_prompts(messages: list[ModelMessage], info: AgentInfo) -> ModelResponse:
        prompts = sum(p.part_kind == "user-prompt" for m in messages for p in m.parts)
        return ModelResponse(parts=[ToolCallPart(info.output_tools[0].name, {"reply": f"{prompts} messages"})])

    with agent.override(model=FunctionModel(count_prompts)):
        for expected in ("1 messages", "2 messages"):  # a new app, and database connection, each time
            db = create_db(path)
            client = TestClient(create_app(Settings(), db, SQLiteStore(db)))
            reply = client.post("/chat", json={"session_id": "test-0004", "message": "Hi"}).json()["reply"]
            assert reply == expected
