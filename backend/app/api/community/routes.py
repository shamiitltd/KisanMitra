from fastapi import APIRouter
from pydantic import BaseModel
from typing import List

router = APIRouter(prefix="/api/v1/community", tags=["Agri Community & Stories"])

class Post(BaseModel):
    id: str
    author: str
    avatar_initials: str
    badge: str
    time_ago: str
    content: str
    likes: int
    comments: int

MOCK_POSTS = [
    {
        "id": "post-1",
        "author": "Gurpreet Singh",
        "avatar_initials": "GS",
        "badge": "Progressive Farmer",
        "time_ago": "2h ago",
        "content": "Tried drip fertigation for Cotton crop this season! Saved nearly 40% water compared to flood irrigation and crop yield is looking dense.",
        "likes": 42,
        "comments": 9
    },
    {
        "id": "post-2",
        "author": "Dr. Anita Sharma",
        "avatar_initials": "AS",
        "badge": "KVK Agronomist",
        "time_ago": "5h ago",
        "content": "Advisory for North India: Expect light rainfall over the next 48 hours. Postpone pesticide sprays until soil moisture stabilizes.",
        "likes": 128,
        "comments": 24
    }
]

@router.get("/posts", response_model=List[Post])
async def get_posts():
    return MOCK_POSTS
