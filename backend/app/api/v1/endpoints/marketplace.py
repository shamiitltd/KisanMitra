from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.ext.asyncio import AsyncSession
from typing import List, Optional
from uuid import UUID
from app.core.database import get_db
from app.schemas.market import ProductCreate, ProductUpdate, ProductResponse
from app.services import crud_market

router = APIRouter(prefix="/marketplace", tags=["Marketplace"])

@router.get("", response_model=List[ProductResponse])
async def read_products(
    category: Optional[str] = Query(None),
    search: Optional[str] = Query(None),
    db: AsyncSession = Depends(get_db)
):
    return await crud_market.get_products(db, category=category, search=search)

@router.post("", response_model=ProductResponse)
async def create_product(product_in: ProductCreate, db: AsyncSession = Depends(get_db)):
    return await crud_market.create_product(db, product_in)

@router.get("/{product_id}", response_model=ProductResponse)
async def read_product(product_id: UUID, db: AsyncSession = Depends(get_db)):
    product = await crud_market.get_product(db, product_id)
    if not product:
        raise HTTPException(status_code=404, detail="Product not found")
    return product

@router.put("/{product_id}", response_model=ProductResponse)
async def update_product(product_id: UUID, product_in: ProductUpdate, db: AsyncSession = Depends(get_db)):
    product = await crud_market.update_product(db, product_id, product_in)
    if not product:
        raise HTTPException(status_code=404, detail="Product not found")
    return product

@router.delete("/{product_id}")
async def delete_product(product_id: UUID, db: AsyncSession = Depends(get_db)):
    success = await crud_market.delete_product(db, product_id)
    if not success:
        raise HTTPException(status_code=404, detail="Product not found")
    return {"message": "Product deleted successfully"}
