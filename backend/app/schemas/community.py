from pydantic import BaseModel, ConfigDict
from typing import Optional
from uuid import UUID
from datetime import datetime

class PostBase(BaseModel):
    author_name: str
    author_role: Optional[str] = "Farmer"
    content: str
    category: Optional[str] = "General"

class PostCreate(PostBase):
    pass

class PostUpdate(BaseModel):
    likes_count: Optional[int] = None
    comments_count: Optional[int] = None

class PostResponse(PostBase):
    id: UUID
    likes_count: int
    comments_count: int
    created_at: datetime

    model_config = ConfigDict(from_attributes=True)
