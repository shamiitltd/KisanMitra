from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
from typing import List, Optional

router = APIRouter(prefix="/api/v1/farms", tags=["Farms & Soil Health"])

class Farm(BaseModel):
    id: str
    name: str
    location: str
    area_acres: float
    active_crop: str
    soil_health_score: int
    irrigation_type: str

class SoilMetrics(BaseModel):
    farm_id: str
    nitrogen_ppm: int
    phosphorus_ppm: int
    potassium_ppm: int
    ph_level: float
    moisture_percent: int
    organic_matter_percent: float

MOCK_FARMS = [
    {
        "id": "farm-001",
        "name": "Green Acres - Field A",
        "location": "Ludhiana, Punjab",
        "area_acres": 4.5,
        "active_crop": "Paddy (Basmati)",
        "soil_health_score": 88,
        "irrigation_type": "Drip System"
    },
    {
        "id": "farm-002",
        "name": "Surya Organic Farm",
        "location": "Karnal, Haryana",
        "area_acres": 2.8,
        "active_crop": "Sugarcane",
        "soil_health_score": 76,
        "irrigation_type": "Canal & Sprinkler"
    }
]

MOCK_SOIL = {
    "farm-001": {
        "farm_id": "farm-001",
        "nitrogen_ppm": 145,
        "phosphorus_ppm": 48,
        "potassium_ppm": 215,
        "ph_level": 6.8,
        "moisture_percent": 64,
        "organic_matter_percent": 2.5
    },
    "farm-002": {
        "farm_id": "farm-002",
        "nitrogen_ppm": 110,
        "phosphorus_ppm": 32,
        "potassium_ppm": 180,
        "ph_level": 7.2,
        "moisture_percent": 55,
        "organic_matter_percent": 1.9
    }
}

@router.get("", response_model=List[Farm])
async def get_farms():
    return MOCK_FARMS

@router.get("/{farm_id}", response_model=Farm)
async def get_farm_details(farm_id: str):
    for f in MOCK_FARMS:
        if f["id"] == farm_id:
            return f
    raise HTTPException(status_code=404, detail="Farm not found")

@router.get("/{farm_id}/soil", response_model=SoilMetrics)
async def get_soil_metrics(farm_id: str):
    if farm_id in MOCK_SOIL:
        return MOCK_SOIL[farm_id]
    return {
        "farm_id": farm_id,
        "nitrogen_ppm": 120,
        "phosphorus_ppm": 40,
        "potassium_ppm": 200,
        "ph_level": 6.9,
        "moisture_percent": 60,
        "organic_matter_percent": 2.2
    }
