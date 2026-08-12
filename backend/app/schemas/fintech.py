from pydantic import BaseModel, ConfigDict
from typing import Optional
from uuid import UUID
from datetime import datetime

class SchemeBase(BaseModel):
    title: str
    category: str
    max_benefit: str
    eligibility_criteria: str
    provider: str
    apply_url: Optional[str] = None

class SchemeCreate(SchemeBase):
    pass

class SchemeResponse(SchemeBase):
    id: UUID
    created_at: datetime

    model_config = ConfigDict(from_attributes=True)
