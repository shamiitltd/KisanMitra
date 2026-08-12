from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.ext.asyncio import AsyncSession
from typing import List
from uuid import UUID
from app.core.database import get_db
from app.schemas.scan import ScanCreate, ScanResponse
from app.services import crud_scans

router = APIRouter(prefix="/scans", tags=["Crop Scans"])

@router.get("", response_model=List[ScanResponse])
async def read_scans(db: AsyncSession = Depends(get_db)):
    return await crud_scans.get_scans(db)

@router.post("", response_model=ScanResponse)
async def create_scan(scan_in: ScanCreate, db: AsyncSession = Depends(get_db)):
    return await crud_scans.create_scan(db, scan_in)

@router.get("/{scan_id}", response_model=ScanResponse)
async def read_scan(scan_id: UUID, db: AsyncSession = Depends(get_db)):
    scan = await crud_scans.get_scan(db, scan_id)
    if not scan:
        raise HTTPException(status_code=404, detail="Crop scan not found")
    return scan

@router.delete("/{scan_id}")
async def delete_scan(scan_id: UUID, db: AsyncSession = Depends(get_db)):
    success = await crud_scans.delete_scan(db, scan_id)
    if not success:
        raise HTTPException(status_code=404, detail="Crop scan not found")
    return {"message": "Crop scan record deleted successfully"}
