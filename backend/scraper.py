"""
Agmarknet Price Scraper for Fasal-Parakh
Fetches commodity prices from data.gov.in API (Official Agmarknet data)

Usage:
    python scraper.py --crop tomato --district pune

This script uses the official data.gov.in API for reliable price data.
"""

import requests
from datetime import datetime, timedelta
import json
import argparse

# data.gov.in API configuration
# Note: You may need to register at data.gov.in to get your own API key
DATA_GOV_API_KEY = "579b464db66ec23bdd000001cdd3946e44ce4aad7209ff7b23ac571b"
DATA_GOV_API_URL = "https://api.data.gov.in/resource/9ef84268-d588-465a-a308-a864a43d0070"

# Commodity name mappings (API uses specific names)
COMMODITY_MAPPING = {
    "tomato": "Tomato",
    "potato": "Potato",
    "onion": "Onion",
    "mango": "Mango",
    "banana": "Banana",
    "rice": "Rice",
    "wheat": "Wheat",
    "apple": "Apple",
    "grapes": "Grapes",
    "cauliflower": "Cauliflower",
    "cabbage": "Cabbage",
    "brinjal": "Brinjal",
    "lady finger": "Ladies Finger",
    "green chilli": "Green Chilli",
    "capsicum": "Capsicum",
}

# Fallback data when API fails
FALLBACK_PRICES = {
    "tomato": {"min": 8, "max": 18, "modal": 12, "market": "Pune"},
    "potato": {"min": 12, "max": 22, "modal": 16, "market": "Pune"},
    "onion": {"min": 15, "max": 28, "modal": 20, "market": "Pune"},
    "mango": {"min": 40, "max": 80, "modal": 55, "market": "Pune"},
    "banana": {"min": 20, "max": 35, "modal": 25, "market": "Pune"},
}

def fetch_from_data_gov(crop: str, district: str = None, state: str = None) -> dict:
    """
    Fetch commodity prices from data.gov.in API (Official Agmarknet data).
    """
    try:
        # Get the commodity name for API
        crop_lower = crop.lower()
        commodity_name = COMMODITY_MAPPING.get(crop_lower, crop.capitalize())
        
        # Build API request
        params = {
            "api-key": DATA_GOV_API_KEY,
            "format": "json",
            "limit": 20,
            "filters[commodity]": commodity_name,
        }
        
        # Add optional filters
        if district:
            params["filters[district]"] = district.capitalize()
        if state:
            params["filters[state]"] = state.capitalize()
        
        filter_info = f"in {district or 'any district'}" if district else "nationwide"
        print(f"[INFO] Fetching {commodity_name} prices {filter_info} from data.gov.in API...")
        
        response = requests.get(DATA_GOV_API_URL, params=params, timeout=10)
        
        if response.status_code == 200:
            data = response.json()
            records = data.get("records", [])
            
            if records:
                # Get the most recent record
                latest = records[0]
                
                # Convert price from Rs/Quintal to Rs/Kg (divide by 100)
                min_price_quintal = float(latest.get("min_price", 0))
                max_price_quintal = float(latest.get("max_price", 0))
                modal_price_quintal = float(latest.get("modal_price", 0))
                
                return {
                    "success": True,
                    "crop": latest.get("commodity", crop.capitalize()),
                    "district": latest.get("district", district or "Various"),
                    "min_price": round(min_price_quintal / 100, 2),  # Convert to Rs/Kg
                    "max_price": round(max_price_quintal / 100, 2),
                    "modal_price": round(modal_price_quintal / 100, 2),
                    "unit": "Rs/Kg",
                    "market": latest.get("market", district or "Various"),
                    "date": latest.get("arrival_date", datetime.now().strftime("%d/%m/%Y")),
                    "source": "data.gov.in",
                    "state": latest.get("state", ""),
                    "variety": latest.get("variety", ""),
                    "raw_prices_per_quintal": {
                        "min": min_price_quintal,
                        "max": max_price_quintal,
                        "modal": modal_price_quintal
                    }
                }
            else:
                print(f"[WARNING] No records found for {commodity_name} {filter_info}")
                return None
        else:
            print(f"[WARNING] API returned status {response.status_code}")
            return None
            
    except Exception as e:
        print(f"[WARNING] data.gov.in API failed: {e}")
        return None


def scrape_agmarknet(crop: str, district: str = "Pune") -> dict:
    """
    Fetch commodity prices - tries data.gov.in API first, falls back to cached data.
    Strategy:
    1. Try with specific district
    2. If no results, try without district filter (nationwide)
    3. If still no results, use fallback cached data
    """
    # Try fetching with specific district first
    result = fetch_from_data_gov(crop, district=district)
    
    if result:
        print(f"[INFO] Successfully fetched live prices from data.gov.in for {district}")
        return result
    
    # If no results for specific district, try nationwide
    print(f"[INFO] No data for {district}, trying nationwide search...")
    result = fetch_from_data_gov(crop, district=None)
    
    if result:
        print(f"[INFO] Successfully fetched live prices from data.gov.in (nearest available market)")
        return result
    
    # Fallback to cached data
    print("[INFO] Using fallback cached data")
    return get_fallback_price(crop, district)


def get_fallback_price(crop: str, district: str) -> dict:
    """Get fallback price data for demo purposes."""
    crop_lower = crop.lower()
    
    if crop_lower in FALLBACK_PRICES:
        data = FALLBACK_PRICES[crop_lower]
        return {
            "success": True,
            "crop": crop.capitalize(),
            "district": district,
            "min_price": data["min"],
            "max_price": data["max"],
            "modal_price": data["modal"],
            "unit": "Rs/Kg",
            "market": data["market"],
            "date": datetime.now().strftime("%Y-%m-%d"),
            "source": "cached"
        }
    
    # Default fallback
    return {
        "success": True,
        "crop": crop.capitalize(),
        "district": district,
        "min_price": 10,
        "max_price": 20,
        "modal_price": 15,
        "unit": "Rs/Kg",
        "market": district,
        "date": datetime.now().strftime("%Y-%m-%d"),
        "source": "default"
    }


def main():
    parser = argparse.ArgumentParser(description="Fetch crop prices from Agmarknet")
    parser.add_argument("--crop", default="tomato", help="Crop name (e.g., tomato, potato)")
    parser.add_argument("--district", default="Pune", help="District name")
    parser.add_argument("--json", action="store_true", help="Output as JSON")
    
    args = parser.parse_args()
    
    result = scrape_agmarknet(args.crop, args.district)
    
    if args.json:
        print(json.dumps(result, indent=2))
    else:
        print(f"\n{'='*40}")
        print(f"  {result['crop']} Prices - {result['district']}")
        print(f"{'='*40}")
        print(f"  Min Price:   ₹{result['min_price']}/kg")
        print(f"  Max Price:   ₹{result['max_price']}/kg")
        print(f"  Modal Price: ₹{result['modal_price']}/kg")
        print(f"  Date:        {result['date']}")
        print(f"  Source:      {result['source']}")
        print(f"{'='*40}\n")


if __name__ == "__main__":
    main()
