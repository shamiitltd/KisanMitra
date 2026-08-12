from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.ext.asyncio import AsyncSession
from typing import List
from uuid import UUID
from app.core.database import get_db
from app.schemas.calendar import CalendarEventCreate, CalendarEventUpdate, CalendarEventResponse
from app.services import crud_calendar

router = APIRouter(prefix="/calendar", tags=["Crop Calendar"])

@router.get("", response_model=List[CalendarEventResponse])
async def read_events(db: AsyncSession = Depends(get_db)):
    return await crud_calendar.get_events(db)

@router.post("", response_model=CalendarEventResponse)
async def create_event(event_in: CalendarEventCreate, db: AsyncSession = Depends(get_db)):
    return await crud_calendar.create_event(db, event_in)

@router.put("/{event_id}", response_model=CalendarEventResponse)
async def update_event(event_id: UUID, event_in: CalendarEventUpdate, db: AsyncSession = Depends(get_db)):
    event = await crud_calendar.update_event(db, event_id, event_in)
    if not event:
        raise HTTPException(status_code=404, detail="Calendar event not found")
    return event

@router.delete("/{event_id}")
async def delete_event(event_id: UUID, db: AsyncSession = Depends(get_db)):
    success = await crud_calendar.delete_event(db, event_id)
    if not success:
        raise HTTPException(status_code=404, detail="Calendar event not found")
    return {"message": "Calendar event deleted successfully"}
