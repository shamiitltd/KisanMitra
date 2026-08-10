from fastapi import APIRouter
from pydantic import BaseModel
from typing import List

router = APIRouter(prefix="/api/v1/fintech", tags=["Fintech & Subsidies"])

class Scheme(BaseModel):
    id: str
    title: str
    category: str
    benefit: str
    provider: str
    eligibility: str

MOCK_SCHEMES = [
    {
        "id": "sch-1",
        "title": "PM-Kisan Samman Nidhi",
        "category": "Direct Benefit Transfer",
        "benefit": "₹6,000 / year (3 equal installments)",
        "provider": "Government of India",
        "eligibility": "Small and marginal farmers holding cultivable land"
    },
    {
        "id": "sch-2",
        "title": "Kisan Credit Card (KCC)",
        "category": "Agricultural Credit",
        "benefit": "Short-term loans up to ₹3,000,000 at 4% effective interest",
        "provider": "NABARD & Partner Banks",
        "eligibility": "Individual/Joint borrowers, Tenant farmers, Self Help Groups"
    },
    {
        "id": "sch-3",
        "title": "Solar Agriculture Pump Subsidy (PM-KUSUM)",
        "category": "Infrastructure Subsidy",
        "benefit": "Up to 60% subsidy for standalone solar pumps",
        "provider": "MNRE",
        "eligibility": "Farmers with grid/off-grid agricultural land"
    }
]

@router.get("/schemes", response_model=List[Scheme])
async def get_schemes():
    return MOCK_SCHEMES
