from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.future import select
from uuid import UUID
from typing import List, Optional
from app.db.models import CommunityPostModel
from app.schemas.community import PostCreate, PostUpdate

async def get_posts(db: AsyncSession, category: Optional[str] = None) -> List[CommunityPostModel]:
    query = select(CommunityPostModel)
    if category and category != 'All':
        query = query.where(CommunityPostModel.category == category)
    query = query.order_by(CommunityPostModel.created_at.desc())
    result = await db.execute(query)
    return result.scalars().all()

async def get_post(db: AsyncSession, post_id: UUID) -> Optional[CommunityPostModel]:
    result = await db.execute(select(CommunityPostModel).where(CommunityPostModel.id == post_id))
    return result.scalar_one_or_none()

async def create_post(db: AsyncSession, post_in: PostCreate) -> CommunityPostModel:
    post = CommunityPostModel(**post_in.model_dump())
    db.add(post)
    await db.commit()
    await db.refresh(post)
    return post

async def like_post(db: AsyncSession, post_id: UUID) -> Optional[CommunityPostModel]:
    post = await get_post(db, post_id)
    if not post:
        return None
    post.likes_count += 1
    await db.commit()
    await db.refresh(post)
    return post

async def delete_post(db: AsyncSession, post_id: UUID) -> bool:
    post = await get_post(db, post_id)
    if not post:
        return False
    await db.delete(post)
    await db.commit()
    return True
