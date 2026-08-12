from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.future import select
from uuid import UUID
from typing import List, Optional
from app.db.models import MarketplaceProductModel
from app.schemas.market import ProductCreate, ProductUpdate

async def get_products(db: AsyncSession, category: Optional[str] = None, search: Optional[str] = None) -> List[MarketplaceProductModel]:
    query = select(MarketplaceProductModel)
    if category and category != 'all':
        query = query.where(MarketplaceProductModel.category == category)
    if search:
        query = query.where(MarketplaceProductModel.title.ilike(f"%{search}%"))
    query = query.order_by(MarketplaceProductModel.created_at.desc())
    result = await db.execute(query)
    return result.scalars().all()

async def get_product(db: AsyncSession, product_id: UUID) -> Optional[MarketplaceProductModel]:
    result = await db.execute(select(MarketplaceProductModel).where(MarketplaceProductModel.id == product_id))
    return result.scalar_one_or_none()

async def create_product(db: AsyncSession, product_in: ProductCreate) -> MarketplaceProductModel:
    product = MarketplaceProductModel(**product_in.model_dump())
    db.add(product)
    await db.commit()
    await db.refresh(product)
    return product

async def update_product(db: AsyncSession, product_id: UUID, product_in: ProductUpdate) -> Optional[MarketplaceProductModel]:
    product = await get_product(db, product_id)
    if not product:
        return None
    for key, value in product_in.model_dump(exclude_unset=True).items():
        setattr(product, key, value)
    await db.commit()
    await db.refresh(product)
    return product

async def delete_product(db: AsyncSession, product_id: UUID) -> bool:
    product = await get_product(db, product_id)
    if not product:
        return False
    await db.delete(product)
    await db.commit()
    return True
