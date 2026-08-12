from pydantic import BaseModel, ConfigDict
from typing import Optional
from uuid import UUID
from datetime import datetime

class ProductBase(BaseModel):
    title: str
    category: str # 'seeds', 'fertilizer', 'rentals', 'produce'
    price: float
    unit: Optional[str] = "item"
    seller_name: str
    rating: Optional[float] = 4.8
    badge: Optional[str] = None
    image_url: Optional[str] = None
    description: Optional[str] = None

class ProductCreate(ProductBase):
    pass

class ProductUpdate(BaseModel):
    title: Optional[str] = None
    category: Optional[str] = None
    price: Optional[float] = None
    unit: Optional[str] = None
    seller_name: Optional[str] = None
    rating: Optional[float] = None
    badge: Optional[str] = None
    description: Optional[str] = None

class ProductResponse(ProductBase):
    id: UUID
    created_at: datetime

    model_config = ConfigDict(from_attributes=True)
