from pydantic import BaseModel, ConfigDict
from typing import Optional
from uuid import UUID
from datetime import datetime

class CalendarEventBase(BaseModel):
    title: str
    date: str
    time: str
    event_type: Optional[str] = "Task"
    notes: Optional[str] = None
    is_completed: Optional[bool] = False

class CalendarEventCreate(CalendarEventBase):
    pass

class CalendarEventUpdate(BaseModel):
    title: Optional[str] = None
    date: Optional[str] = None
    time: Optional[str] = None
    event_type: Optional[str] = None
    notes: Optional[str] = None
    is_completed: Optional[bool] = None

class CalendarEventResponse(CalendarEventBase):
    id: UUID
    created_at: datetime

    model_config = ConfigDict(from_attributes=True)
