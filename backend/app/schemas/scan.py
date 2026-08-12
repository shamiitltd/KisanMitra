from pydantic import BaseModel, ConfigDict
from typing import Optional
from uuid import UUID
from datetime import datetime

class ScanBase(BaseModel):
    crop_type: str
    image_url: Optional[str] = None
    diagnosis: str
    severity: str
    confidence: Optional[int] = 95
    treatment_recommendation: str

class ScanCreate(ScanBase):
    pass

class ScanResponse(ScanBase):
    id: UUID
    user_id: Optional[UUID] = None
    scanned_at: datetime

    model_config = ConfigDict(from_attributes=True)
