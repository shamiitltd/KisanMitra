from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.future import select
from uuid import UUID
from typing import List, Optional
from app.db.models import CropCalendarEventModel
from app.schemas.calendar import CalendarEventCreate, CalendarEventUpdate

async def get_events(db: AsyncSession) -> List[CropCalendarEventModel]:
    result = await db.execute(select(CropCalendarEventModel).order_by(CropCalendarEventModel.date.asc()))
    return result.scalars().all()

async def get_event(db: AsyncSession, event_id: UUID) -> Optional[CropCalendarEventModel]:
    result = await db.execute(select(CropCalendarEventModel).where(CropCalendarEventModel.id == event_id))
    return result.scalar_one_or_none()

async def create_event(db: AsyncSession, event_in: CalendarEventCreate) -> CropCalendarEventModel:
    event = CropCalendarEventModel(**event_in.model_dump())
    db.add(event)
    await db.commit()
    await db.refresh(event)
    return event

async def update_event(db: AsyncSession, event_id: UUID, event_in: CalendarEventUpdate) -> Optional[CropCalendarEventModel]:
    event = await get_event(db, event_id)
    if not event:
        return None
    for key, value in event_in.model_dump(exclude_unset=True).items():
        setattr(event, key, value)
    await db.commit()
    await db.refresh(event)
    return event

async def delete_event(db: AsyncSession, event_id: UUID) -> bool:
    event = await get_event(db, event_id)
    if not event:
        return False
    await db.delete(event)
    await db.commit()
    return True
