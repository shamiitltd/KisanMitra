from pydantic import BaseModel, ConfigDict
from typing import Optional
from uuid import UUID
from datetime import datetime

class FarmBase(BaseModel):
    name: str
    location: str
    area_acres: float
    active_crop: str
    soil_health_score: Optional[int] = 85
    irrigation_type: Optional[str] = "Drip System"

class FarmCreate(FarmBase):
    pass

class FarmUpdate(BaseModel):
    name: Optional[str] = None
    location: Optional[str] = None
    area_acres: Optional[float] = None
    active_crop: Optional[str] = None
    soil_health_score: Optional[int] = None
    irrigation_type: Optional[str] = None

class FarmResponse(FarmBase):
    id: UUID
    user_id: Optional[UUID] = None
    created_at: datetime

    model_config = ConfigDict(from_attributes=True)


class SoilMetricBase(BaseModel):
    nitrogen_ppm: int = 140
    phosphorus_ppm: int = 45
    potassium_ppm: int = 210
    ph_level: float = 6.8
    moisture_percent: int = 62
    organic_matter_percent: float = 2.4

class SoilMetricCreate(SoilMetricBase):
    farm_id: UUID

class SoilMetricResponse(SoilMetricBase):
    id: UUID
    farm_id: UUID
    tested_at: datetime

    model_config = ConfigDict(from_attributes=True)
