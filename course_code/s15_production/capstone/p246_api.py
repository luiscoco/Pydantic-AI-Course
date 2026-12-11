# Prompt #246 - capstone API
# Run: python p246_api.py, then .\chat.ps1 "..." for a booking in two messages, and GET /bookings/BK-0001

import sqlite3

import uvicorn
from fastapi import FastAPI, HTTPException
from pydantic_ai import ModelMessage

from p242_models import Booking, ChatRequest, ChatResponse
from p243_architecture import Deps, Settings
from p244_tools import create_db, get_booking
from p245_agent import agent


class MemoryStore:
    """Chat history per session, in memory. Prompt #247 keeps it in SQLite instead."""

    def __init__(self) -> None:
        self.chats: dict[str, list[ModelMessage]] = {}

    def load(self, session_id: str) -> list[ModelMessage]:
        return self.chats.get(session_id, [])

    def save(self, session_id: str, messages: list[ModelMessage]) -> None:
        self.chats[session_id] = messages


def create_app(settings: Settings, db: sqlite3.Connection | None = None, store=None) -> FastAPI:
    """Build the app; tests pass their own database and store."""
    db = db or create_db(settings.db_path)
    store = store or MemoryStore()
    app = FastAPI(title="Ridgeway workshop assistant")

    @app.get("/health")
    async def health() -> dict[str, str]:  # for load balancers and container platforms
        return {"status": "ok", "model": settings.model}

    @app.post("/chat")
    async def chat(request: ChatRequest) -> ChatResponse:
        history = store.load(request.session_id)
        result = await agent.run(request.message, deps=Deps(db=db), message_history=history)
        store.save(request.session_id, result.all_messages())
        reply = result.output
        booking = get_booking(db, reply.booking_id) if reply.booking_id else None  # from the database
        return ChatResponse(reply=reply.reply, booking=booking, handoff=reply.handoff)

    @app.get("/bookings/{booking_id}")
    async def booking(booking_id: str) -> Booking:
        found = get_booking(db, booking_id)
        if found is None:
            raise HTTPException(status_code=404, detail=f"No booking {booking_id}")
        return found

    return app


if __name__ == "__main__":
    settings = Settings()
    uvicorn.run(create_app(settings), host=settings.host, port=settings.port)
