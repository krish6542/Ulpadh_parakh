"""
Fasal-Parakh FastAPI Backend
Provides REST API for market prices and crop data.

Run with: uvicorn main:app --reload --port 8000
"""

from fastapi import FastAPI, Query
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from datetime import datetime
from typing import Optional
import uvicorn

from scraper import scrape_agmarknet, get_fallback_price

app = FastAPI(
    title="Fasal-Parakh API",
    description="Market price API for Indian farmers",
    version="1.0.0"
)

# CORS for Flutter app
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


class PriceResponse(BaseModel):
    success: bool
    crop: str
    district: str
    min_price: float
    max_price: float
    modal_price: float
    unit: str
    market: str
    date: str
    source: str


class HealthResponse(BaseModel):
    status: str
    timestamp: str
    version: str


@app.get("/health", response_model=HealthResponse)
def health_check():
    """Health check endpoint for connectivity testing."""
    return HealthResponse(
        status="healthy",
        timestamp=datetime.now().isoformat(),
        version="1.0.0"
    )


@app.get("/api/price", response_model=PriceResponse)
def get_price(
    crop: str = Query(default="tomato", description="Crop name"),
    district: str = Query(default="Pune", description="District name")
):
    """
    Get current market price for a crop.
    
    - **crop**: Name of the crop (tomato, potato, onion, etc.)
    - **district**: District/market name
    """
    result = scrape_agmarknet(crop, district)
    return PriceResponse(**result)


@app.get("/api/crops")
def list_crops():
    """List available crops with cached prices."""
    return {
        "crops": ["tomato", "potato", "onion", "mango", "banana"],
        "districts": ["Pune", "Mumbai", "Nashik", "Nagpur"]
    }


@app.get("/api/predict")
def predict_price(
    crop: str = Query(default="tomato"),
    current_price: float = Query(default=12.0),
    days_ahead: int = Query(default=5, ge=1, le=30)
):
    """
    Simple price prediction (heuristic-based).
    TODO: Replace with ML model for production.
    """
    # Simple growth rate assumption
    growth_rate = 0.02  # 2% per day for perishables
    predicted = current_price * (1 + growth_rate * days_ahead)
    
    return {
        "crop": crop,
        "current_price": current_price,
        "predicted_price": round(predicted, 2),
        "days_ahead": days_ahead,
        "confidence": 0.65,
        "note": "Heuristic prediction - not for production use"
    }


if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)
