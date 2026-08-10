from fastapi import APIRouter, Query
from pydantic import BaseModel
from typing import List, Optional

router = APIRouter(prefix="/api/v1/market", tags=["Marketplace"])

class Product(BaseModel):
    id: str
    title: str
    category: str  # 'seeds', 'fertilizer', 'rentals', 'produce'
    price: float
    unit: str
    seller_name: str
    rating: float
    badge: Optional[str] = None
    description: str

MOCK_PRODUCTS = [
    {
        "id": "prod-1",
        "title": "Pusa Basmati 1509 Seeds",
        "category": "seeds",
        "price": 1250.0,
        "unit": "25kg bag",
        "seller_name": "IARI Certified Seeds",
        "rating": 4.9,
        "badge": "Top Seller",
        "description": "High yielding aromatic paddy seeds certified by IARI"
    },
    {
        "id": "prod-2",
        "title": "Nano Urea Liquid (500ml)",
        "category": "fertilizer",
        "price": 240.0,
        "unit": "bottle",
        "seller_name": "IFFCO Official Store",
        "rating": 4.8,
        "badge": "Govt Subsidy",
        "description": "Eco-friendly foliar nitrogen spray replacing 1 bag of conventional urea"
    },
    {
        "id": "prod-3",
        "title": "Mahindra 575 DI Tractor",
        "category": "rentals",
        "price": 800.0,
        "unit": "per hour",
        "seller_name": "Rajesh Agri Services",
        "rating": 4.7,
        "badge": "Verified Owner",
        "description": "45 HP diesel tractor equipped with heavy rotavator"
    },
    {
        "id": "prod-4",
        "title": "Fresh Organic Tomatoes",
        "category": "produce",
        "price": 40.0,
        "unit": "per kg",
        "seller_name": "Green Valley Organic Farm",
        "rating": 4.9,
        "badge": "Organic Grade A",
        "description": "Chemical-free harvested red tomatoes"
    }
]

@router.get("/products", response_model=List[Product])
async def get_products(category: Optional[str] = Query(None, description="Filter by category")):
    if category:
        return [p for p in MOCK_PRODUCTS if p["category"].lower() == category.lower()]
    return MOCK_PRODUCTS
