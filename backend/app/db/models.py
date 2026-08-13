import uuid
from datetime import datetime
from sqlalchemy import Column, String, Float, Integer, Boolean, DateTime, ForeignKey, Text, Numeric
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import relationship
from app.core.database import Base

class FarmModel(Base):
    __tablename__ = "farms"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), nullable=True)
    name = Column(String, nullable=False)
    location = Column(String, nullable=False)
    area_acres = Column(Float, default=1.0)
    active_crop = Column(String, nullable=False)
    soil_health_score = Column(Integer, default=85)
    irrigation_type = Column(String, default="Drip System")
    created_at = Column(DateTime, default=datetime.utcnow)

    soil_metrics = relationship("SoilMetricModel", back_populates="farm", cascade="all, delete-orphan")


class SoilMetricModel(Base):
    __tablename__ = "soil_metrics"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    farm_id = Column(UUID(as_uuid=True), ForeignKey("farms.id", ondelete="CASCADE"), nullable=False)
    nitrogen_ppm = Column(Integer, default=140)
    phosphorus_ppm = Column(Integer, default=45)
    potassium_ppm = Column(Integer, default=210)
    ph_level = Column(Float, default=6.8)
    moisture_percent = Column(Integer, default=62)
    organic_matter_percent = Column(Float, default=2.4)
    tested_at = Column(DateTime, default=datetime.utcnow)

    farm = relationship("FarmModel", back_populates="soil_metrics")


class MarketplaceProductModel(Base):
    __tablename__ = "marketplace_products"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    title = Column(String, nullable=False)
    category = Column(String, nullable=False)  # 'seeds', 'fertilizer', 'rentals', 'produce'
    price = Column(Float, nullable=False)
    unit = Column(String, default="item")
    seller_name = Column(String, nullable=False)
    rating = Column(Float, default=4.8)
    badge = Column(String, nullable=True)
    image_url = Column(String, nullable=True)
    description = Column(Text, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow)


class CropScanModel(Base):
    __tablename__ = "crop_scans"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id = Column(UUID(as_uuid=True), nullable=True)
    crop_type = Column(String, nullable=False)
    image_url = Column(String, nullable=True)
    diagnosis = Column(String, nullable=False)
    severity = Column(String, nullable=False)  # 'Low', 'Moderate', 'Severe'
    confidence = Column(Integer, default=95)
    treatment_recommendation = Column(Text, nullable=False)
    scanned_at = Column(DateTime, default=datetime.utcnow)


class CommunityPostModel(Base):
    __tablename__ = "community_posts"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    author_name = Column(String, nullable=False)
    author_role = Column(String, default="Farmer")
    content = Column(Text, nullable=False)
    category = Column(String, default="General")
    likes_count = Column(Integer, default=0)
    comments_count = Column(Integer, default=0)
    created_at = Column(DateTime, default=datetime.utcnow)


class FinancialSchemeModel(Base):
    __tablename__ = "financial_schemes"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    title = Column(String, nullable=False)
    category = Column(String, nullable=False)  # 'Subsidy', 'Loan', 'Insurance'
    max_benefit = Column(String, nullable=False)
    eligibility_criteria = Column(Text, nullable=False)
    provider = Column(String, nullable=False)
    apply_url = Column(String, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow)


class CropCalendarEventModel(Base):
    __tablename__ = "crop_calendar_events"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    title = Column(String, nullable=False)
    date = Column(String, nullable=False)
    time = Column(String, nullable=False)
    event_type = Column(String, default="Task")
    notes = Column(Text, nullable=True)
    is_completed = Column(Boolean, default=False)
    created_at = Column(DateTime, default=datetime.utcnow)
