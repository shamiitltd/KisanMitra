from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.future import select
from uuid import UUID
from typing import List, Optional
from app.db.models import CropScanModel
from app.schemas.scan import ScanCreate

async def get_scans(db: AsyncSession) -> List[CropScanModel]:
    result = await db.execute(select(CropScanModel).order_by(CropScanModel.scanned_at.desc()))
    return result.scalars().all()

async def get_scan(db: AsyncSession, scan_id: UUID) -> Optional[CropScanModel]:
    result = await db.execute(select(CropScanModel).where(CropScanModel.id == scan_id))
    return result.scalar_one_or_none()

async def create_scan(db: AsyncSession, scan_in: ScanCreate) -> CropScanModel:
    scan = CropScanModel(**scan_in.model_dump())
    db.add(scan)
    await db.commit()
    await db.refresh(scan)
    return scan

async def delete_scan(db: AsyncSession, scan_id: UUID) -> bool:
    scan = await get_scan(db, scan_id)
    if not scan:
        return False
    await db.delete(scan)
    await db.commit()
    return True
