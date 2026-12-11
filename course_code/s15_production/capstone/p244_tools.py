# Prompt #244 - capstone tools and dependencies
# Run: the workshop database and its functions, without a model: find slots, book, book again, an e-bike in Leeds

import sqlite3
from datetime import date, datetime, time, timedelta

from pydantic_ai import FunctionToolset, ModelRetry, RunContext

from p242_models import PRICES, Booking, Service, Slot, Workshop
from p243_architecture import Deps

SCHEMA = """
CREATE TABLE IF NOT EXISTS slots (id INTEGER PRIMARY KEY, workshop TEXT, start TEXT);
CREATE TABLE IF NOT EXISTS bookings (id TEXT PRIMARY KEY, slot_id INTEGER UNIQUE REFERENCES slots(id),
                                     customer_name TEXT, bike TEXT, service TEXT, price_gbp INTEGER);
"""


def create_db(path: str = ":memory:", today: date | None = None) -> sqlite3.Connection:
    """Open the database, and create two weeks of slots the first time."""
    db = sqlite3.connect(path, check_same_thread=False)  # tools run in worker threads (lecture 52)
    db.row_factory = sqlite3.Row
    db.executescript(SCHEMA)
    if db.execute("SELECT COUNT(*) FROM slots").fetchone()[0] == 0:
        day = today or date.today()
        for _ in range(14):
            day += timedelta(days=1)
            if day.weekday() < 5:  # Monday to Friday
                for workshop in ("Leeds", "York"):
                    for hour in (9, 11, 14, 16):
                        db.execute("INSERT INTO slots (workshop, start) VALUES (?, ?)",
                                   (workshop, datetime.combine(day, time(hour)).isoformat()))
        db.commit()
    return db


def find_free_slots(db: sqlite3.Connection, workshop: str, day: date | None, after: date) -> list[Slot]:
    query = ("SELECT s.* FROM slots s LEFT JOIN bookings b ON b.slot_id = s.id "
             "WHERE b.id IS NULL AND s.workshop = ? AND s.start > ?")
    args: list = [workshop, after.isoformat()]
    if day:
        query += " AND date(s.start) = ?"
        args.append(day.isoformat())
    rows = db.execute(query + " ORDER BY s.start LIMIT 6", args).fetchall()
    return [Slot(**dict(row)) for row in rows]


def create_booking(db: sqlite3.Connection, slot_id: int, customer_name: str, bike: str, service: str) -> Booking:
    slot = db.execute("SELECT * FROM slots WHERE id = ?", (slot_id,)).fetchone()
    if slot is None:
        raise ValueError(f"There is no slot {slot_id}.")
    if service == "e-bike service" and slot["workshop"] != "York":
        raise ValueError("E-bike services are only done in York.")
    booking_id = f"BK-{db.execute('SELECT COUNT(*) FROM bookings').fetchone()[0] + 1:04d}"
    try:
        db.execute("INSERT INTO bookings VALUES (?, ?, ?, ?, ?, ?)",
                   (booking_id, slot_id, customer_name, bike, service, PRICES[service]))
        db.commit()
    except sqlite3.IntegrityError:  # UNIQUE(slot_id): someone else booked it first
        raise ValueError(f"Slot {slot_id} is already booked.") from None
    return get_booking(db, booking_id)


def get_booking(db: sqlite3.Connection, booking_id: str) -> Booking | None:
    row = db.execute("SELECT b.*, s.workshop, s.start FROM bookings b JOIN slots s ON s.id = b.slot_id "
                     "WHERE b.id = ?", (booking_id,)).fetchone()
    if row is None:
        return None
    slot = Slot(id=row["slot_id"], workshop=row["workshop"], start=row["start"])
    return Booking(id=row["id"], customer_name=row["customer_name"], bike=row["bike"],
                   service=row["service"], slot=slot, price_gbp=row["price_gbp"])


workshop_tools = FunctionToolset[Deps]()  # the tools: thin wrappers around the functions above (lecture 44)


@workshop_tools.tool_plain
def services() -> dict[str, int]:
    """The workshop services and their prices in GBP. E-bike services are only done in York."""
    return PRICES


@workshop_tools.tool
def find_slots(ctx: RunContext[Deps], workshop: Workshop, day: date | None = None) -> list[Slot]:
    """Find free slots in a workshop, on one day or from tomorrow on."""
    return find_free_slots(ctx.deps.db, workshop, day, after=ctx.deps.today + timedelta(days=1))


@workshop_tools.tool
def book(ctx: RunContext[Deps], slot_id: int, customer_name: str, bike: str, service: Service) -> Booking:
    """Book a slot. Only call this after the customer confirmed the slot and the price."""
    try:
        return create_booking(ctx.deps.db, slot_id, customer_name, bike, service)
    except ValueError as e:
        raise ModelRetry(str(e)) from None  # the model reads the reason and can offer something else


if __name__ == "__main__":
    db = create_db(today=date(2026, 12, 11))
    print(f"{db.execute('SELECT COUNT(*) FROM slots').fetchone()[0]} slots created")
    slots = find_free_slots(db, "York", date(2026, 12, 15), after=date(2026, 12, 12))
    print("York, Tuesday 15:", [f"#{s.id} {s.start:%H:%M}" for s in slots])
    print(create_booking(db, slots[0].id, "Ana Silva", "Volt 500", "e-bike service"))
    print("York, Tuesday 15:", [f"#{s.id} {s.start:%H:%M}" for s in find_free_slots(
        db, "York", date(2026, 12, 15), after=date(2026, 12, 12))])
    for slot_id, service in [(slots[0].id, "brake repair"), (1, "e-bike service")]:
        try:
            create_booking(db, slot_id, "Tom Becker", "Ridgeway Trail", service)
        except ValueError as e:
            print(f"slot {slot_id}, {service}: {e}")
