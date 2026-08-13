from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.ext.asyncio import AsyncSession
from typing import List, Optional
from uuid import UUID
from app.core.database import get_db
from app.schemas.community import PostCreate, PostResponse
from app.services import crud_community

router = APIRouter(prefix="/community", tags=["Community"])

@router.get("", response_model=List[PostResponse])
async def read_posts(
    category: Optional[str] = Query(None),
    db: AsyncSession = Depends(get_db)
):
    return await crud_community.get_posts(db, category=category)

@router.post("", response_model=PostResponse)
async def create_post(post_in: PostCreate, db: AsyncSession = Depends(get_db)):
    return await crud_community.create_post(db, post_in)

@router.post("/{post_id}/like", response_model=PostResponse)
async def like_post(post_id: UUID, db: AsyncSession = Depends(get_db)):
    post = await crud_community.like_post(db, post_id)
    if not post:
        raise HTTPException(status_code=404, detail="Community post not found")
    return post

@router.delete("/{post_id}")
async def delete_post(post_id: UUID, db: AsyncSession = Depends(get_db)):
    success = await crud_community.delete_post(db, post_id)
    if not success:
        raise HTTPException(status_code=404, detail="Community post not found")
    return {"message": "Post deleted successfully"}
