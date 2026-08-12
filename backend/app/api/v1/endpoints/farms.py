from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.ext.asyncio import AsyncSession
from typing import List
from uuid import UUID
from app.core.database import get_db
from app.schemas.farm import FarmCreate, FarmUpdate, FarmResponse, SoilMetricResponse
from app.services import crud_farms

router = APIRouter(prefix="/farms", tags=["Farms & Soil"])

@router.get("", response_model=List[FarmResponse])
async def read_farms(db: AsyncSession = Depends(get_db)):
    return await crud_farms.get_farms(db)

@router.post("", response_model=FarmResponse)
async def create_farm(farm_in: FarmCreate, db: AsyncSession = Depends(get_db)):
    return await crud_farms.create_farm(db, farm_in)

@router.get("/{farm_id}", response_model=FarmResponse)
async def read_farm(farm_id: UUID, db: AsyncSession = Depends(get_db)):
    farm = await crud_farms.get_farm(db, farm_id)
    if not farm:
        raise HTTPException(status_code=404, detail="Farm not found")
    return farm

@router.put("/{farm_id}", response_model=FarmResponse)
async def update_farm(farm_id: UUID, farm_in: FarmUpdate, db: AsyncSession = Depends(get_db)):
    farm = await crud_farms.update_farm(db, farm_id, farm_in)
    if not farm:
        raise HTTPException(status_code=404, detail="Farm not found")
    return farm

@router.delete("/{farm_id}")
async def delete_farm(farm_id: UUID, db: AsyncSession = Depends(get_db)):
    success = await crud_farms.delete_farm(db, farm_id)
    if not success:
        raise HTTPException(status_code=404, detail="Farm not found")
    return {"message": "Farm deleted successfully"}

@router.get("/{farm_id}/soil", response_model=SoilMetricResponse)
async def read_soil_metric(farm_id: UUID, db: AsyncSession = Depends(get_db)):
    soil = await crud_farms.get_soil_metric(db, farm_id)
    return soil
