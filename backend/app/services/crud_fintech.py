from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.future import select
from uuid import UUID
from typing import List, Optional
from app.db.models import FinancialSchemeModel
from app.schemas.fintech import SchemeCreate

async def get_schemes(db: AsyncSession, category: Optional[str] = None) -> List[FinancialSchemeModel]:
    query = select(FinancialSchemeModel)
    if category and category != 'All':
        query = query.where(FinancialSchemeModel.category == category)
    query = query.order_by(FinancialSchemeModel.created_at.desc())
    result = await db.execute(query)
    return result.scalars().all()

async def create_scheme(db: AsyncSession, scheme_in: SchemeCreate) -> FinancialSchemeModel:
    scheme = FinancialSchemeModel(**scheme_in.model_dump())
    db.add(scheme)
    await db.commit()
    await db.refresh(scheme)
    return scheme
