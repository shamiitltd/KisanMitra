from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.future import select
from uuid import UUID
from typing import List, Optional
from app.db.models import FarmModel, SoilMetricModel
from app.schemas.farm import FarmCreate, FarmUpdate, SoilMetricCreate

async def get_farms(db: AsyncSession) -> List[FarmModel]:
    result = await db.execute(select(FarmModel).order_by(FarmModel.created_at.desc()))
    return result.scalars().all()

async def get_farm(db: AsyncSession, farm_id: UUID) -> Optional[FarmModel]:
    result = await db.execute(select(FarmModel).where(FarmModel.id == farm_id))
    return result.scalar_one_or_none()

async def create_farm(db: AsyncSession, farm_in: FarmCreate) -> FarmModel:
    farm = FarmModel(**farm_in.model_dump())
    db.add(farm)
    await db.commit()
    await db.refresh(farm)
    
    # Auto-create baseline soil metric for new farm
    soil = SoilMetricModel(farm_id=farm.id)
    db.add(soil)
    await db.commit()
    return farm

async def update_farm(db: AsyncSession, farm_id: UUID, farm_in: FarmUpdate) -> Optional[FarmModel]:
    farm = await get_farm(db, farm_id)
    if not farm:
        return None
    for key, value in farm_in.model_dump(exclude_unset=True).items():
        setattr(farm, key, value)
    await db.commit()
    await db.refresh(farm)
    return farm

async def delete_farm(db: AsyncSession, farm_id: UUID) -> bool:
    farm = await get_farm(db, farm_id)
    if not farm:
        return False
    await db.delete(farm)
    await db.commit()
    return True

async def get_soil_metric(db: AsyncSession, farm_id: UUID) -> Optional[SoilMetricModel]:
    result = await db.execute(select(SoilMetricModel).where(SoilMetricModel.farm_id == farm_id))
    soil = result.scalar_one_or_none()
    if not soil:
        # Fallback create standard metrics if none exist
        soil = SoilMetricModel(farm_id=farm_id)
        db.add(soil)
        await db.commit()
        await db.refresh(soil)
    return soil
