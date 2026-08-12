from fastapi import APIRouter
from app.api.v1.endpoints import (
    farms,
    marketplace,
    scans,
    community,
    fintech,
    calendar,
)

api_router = APIRouter(prefix="/api/v1")

api_router.include_router(farms.router)
api_router.include_router(marketplace.router)
api_router.include_router(scans.router)
api_router.include_router(community.router)
api_router.include_router(fintech.router)
api_router.include_router(calendar.router)
