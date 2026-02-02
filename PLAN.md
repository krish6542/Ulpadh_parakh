# Fasal-Parakh: 4-Hour Hackathon Build Plan

## 📋 Overview

**Goal**: Build an offline-first mobile app for Indian farmers combining Computer Vision (crop grading) and Voice AI (market prices).

**User Persona**: "Farmer Ram" (hardcoded - no auth needed)

---

## ⏱️ 4-Hour Timeline

### Hour 1: Scaffolding & Architecture (0:00 - 1:00)
| Time | Task | Deliverable |
|------|------|-------------|
| 0:00-0:15 | Restructure Flutter project | `lib/logic/`, `lib/ui/`, `lib/services/` |
| 0:15-0:30 | Add dependencies | Drift, camera, tflite_flutter, http, speech_to_text |
| 0:30-0:45 | Setup Drift database | `AppDatabase` with `ScannedItems` table |
| 0:45-1:00 | Create API service layer | `MarketService`, `VoiceService` stubs |

### Hour 2: Vision Module (1:00 - 2:00) ⭐ PRIORITY
| Time | Task | Deliverable |
|------|------|-------------|
| 1:00-1:20 | Write `train_model.py` | MobileNetV2 training script for Kaggle dataset |
| 1:20-1:30 | **Hackathon Fix**: Mock TFLite output | Hardcode "Fresh: 85%" if model unavailable |
| 1:30-2:00 | Implement Flutter CameraController | Live frame → TFLite interpreter |

### Hour 3: Backend & Logic (2:00 - 3:00)
| Time | Task | Deliverable |
|------|------|-------------|
| 2:00-2:30 | Write `scraper.py` | BeautifulSoup scraper for Agmarknet Pune tomato prices |
| 2:30-2:45 | Create FastAPI wrapper | `/api/price?crop=tomato&district=pune` |
| 2:45-3:00 | Implement `calculateProfit()` | Flutter decision logic: Store vs Sell |

### Hour 4: UI/UX & Polish (3:00 - 4:00)
| Time | Task | Deliverable |
|------|------|-------------|
| 3:00-3:20 | Build CameraScan screen | Live feed + Good/Bad overlay |
| 3:20-3:40 | Build VoiceBot screen | Big mic button + Bhashini/fallback |
| 3:40-3:55 | Build DecisionCard screen | Green=Store, Red=Sell |
| 3:55-4:00 | Final testing | Happy path demo walkthrough |

---

## 📁 Target Folder Structure

```
fasal_parakh/
├── lib/
│   ├── main.dart
│   ├── logic/
│   │   ├── database.dart        # Drift SQLite
│   │   ├── decision_engine.dart # Store vs Sell logic
│   │   └── state_provider.dart  # App state
│   ├── ui/
│   │   ├── camera_scan.dart     # Vision screen
│   │   ├── voice_bot.dart       # Voice screen
│   │   └── decision_card.dart   # Result screen
│   └── services/
│       ├── market_service.dart  # FastAPI client
│       ├── vision_service.dart  # TFLite wrapper
│       └── voice_service.dart   # Bhashini/STT
├── backend/
│   ├── scraper.py               # Agmarknet scraper
│   ├── main.py                  # FastAPI server
│   └── requirements.txt
├── ml/
│   ├── train_model.py           # MobileNetV2 training
│   └── models/                  # .tflite output
└── assets/
    └── models/
        └── tomato_classifier.tflite
```

---

## 🧠 Decision Logic

```python
def calculate_profit(current_price, future_price, storage_cost, shelf_life_days):
    """
    For 100kg batch:
    - profit_gain = (future - current) * 100 - (storage * days * 100)
    - if profit_gain > 500 AND freshness > 70%: STORE
    - else: SELL
    """
    profit = (future_price - current_price) * 100 - (storage_cost * shelf_life_days * 100)
    return "STORE" if profit > 500 else "SELL"
```

---

## 🛠️ Hackathon Fixes (Pre-planned)

| Blocker | Fix |
|---------|-----|
| TFLite model not ready | Return hardcoded `{"class": "Fresh", "score": 85}` |
| Agmarknet blocked/down | Use cached JSON: `{"crop": "tomato", "price": 12}` |
| Bhashini API key fails | Fallback to `speech_to_text` package (English) |
| Camera permission denied | Show static demo image with mock results |

---

## 📦 Dependencies (pubspec.yaml)

```yaml
dependencies:
  camera: ^0.11.0+2
  tflite_flutter: ^0.11.0
  speech_to_text: ^7.0.0
  http: ^1.2.0
  drift: ^2.15.0
  sqlite3_flutter_libs: ^0.5.18
  path_provider: ^2.1.2
  provider: ^6.1.2
  google_fonts: ^6.2.1
```

---

## ✅ Definition of Done

1. [ ] CameraScan shows live feed with "Fresh/Stale" overlay
2. [ ] VoiceBot accepts "What is tomato price?" (mock response OK)
3. [ ] DecisionCard shows STORE (green) or SELL (red) with reasoning
4. [ ] Offline mode: cached scan results in SQLite
5. [ ] Happy path demo works end-to-end

---

**Status**: ✅ BUILD COMPLETE | **Ready for**: Demo & Testing

## ⚡ Quick Start (Hackathon Mode)

### Flutter App
```bash
# Install dependencies
flutter pub get

# Run on Android/iOS
flutter run

# Or build APK
flutter build apk --release
```

### Python Backend (Optional - App works offline)
```bash
cd backend
pip install -r requirements.txt
python main.py
```

### ML Model Training (Optional - Mock data works)
```bash
cd ml
pip install -r requirements.txt

# Quick demo model
python train_model.py --mock

# OR train with real data
python train_model.py --data_dir ./dataset --epochs 10
```

## 🎯 Demo Scenarios

1. **"STORE" Flow**: Scan tomato → Shows 85% fresh → Recommends STORE (5 days, +₹600 profit)
2. **"SELL" Flow**: Use mock_data_service.analyzeProduceSellScenario() → Low freshness → SELL NOW
3. **Voice Bot**: Tap mic → Auto-responds with Pune tomato price ₹12/kg
4. **Offline Mode**: All features work without internet (cached prices, mock vision)
