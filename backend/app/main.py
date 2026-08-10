from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api.ai.routes import router as ai_router
from app.api.auth.routes import router as auth_router
from app.api.community.routes import router as community_router
from app.api.farms.routes import router as farms_router
from app.api.fintech.routes import router as fintech_router
from app.api.market.routes import router as market_router
from app.core.config import settings


app = FastAPI(
    title=settings.project_name,
    version=settings.version,
    description="Backend API for KisanMitra - Smart Agriculture Platform",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


app.include_router(auth_router)
app.include_router(farms_router)
app.include_router(market_router)
app.include_router(fintech_router)
app.include_router(community_router)
app.include_router(ai_router)


@app.get("/")
async def root():
    return {
        "message": "Welcome to KisanMitra API",
        "status": "online",
        "docs_url": "/docs",
    }


@app.get("/health")
async def health_check():
    return {"status": "healthy"}
