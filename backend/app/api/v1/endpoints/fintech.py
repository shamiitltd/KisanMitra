from fastapi import APIRouter, Depends, Query
from sqlalchemy.ext.asyncio import AsyncSession
from typing import List, Optional
from app.core.database import get_db
from app.schemas.fintech import SchemeCreate, SchemeResponse
from app.services import crud_fintech

router = APIRouter(prefix="/fintech", tags=["Fintech & Schemes"])

@router.get("/schemes", response_model=List[SchemeResponse])
async def read_schemes(
    category: Optional[str] = Query(None),
    db: AsyncSession = Depends(get_db)
):
    return await crud_fintech.get_schemes(db, category=category)

@router.post("/schemes", response_model=SchemeResponse)
async def create_scheme(scheme_in: SchemeCreate, db: AsyncSession = Depends(get_db)):
    return await crud_fintech.create_scheme(db, scheme_in)
