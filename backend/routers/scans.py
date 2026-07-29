from fastapi import APIRouter, File, UploadFile
from pydantic import BaseModel
from typing import Optional

router = APIRouter(prefix="/api/v1/scans", tags=["AI Crop Diagnostics"])

class ScanResult(BaseModel):
    crop_name: str
    diagnosis: str
    severity: str  # 'Low', 'Moderate', 'Severe'
    confidence_score: float
    pathogen: str
    symptoms: str
    treatment_steps: list[str]

@router.post("/analyze", response_model=ScanResult)
async def analyze_crop_image(file: Optional[UploadFile] = File(None)):
    # Mock AI vision analysis pipeline for demonstration
    return {
        "crop_name": "Wheat / Paddy",
        "diagnosis": "Yellow Rust (Puccinia striiformis)",
        "severity": "Moderate",
        "confidence_score": 96.4,
        "pathogen": "Fungal Spores",
        "symptoms": "Yellow stripe pustules observed on upper leaf blade surface.",
        "treatment_steps": [
            "Spray Propiconazole 25 EC @ 1 ml/litre water immediately.",
            "Maintain proper drainage to reduce micro-humidity in field.",
            "Avoid excessive nitrogen fertilizer application."
        ]
    }
