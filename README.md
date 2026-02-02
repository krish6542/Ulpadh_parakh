# Ulpadh-Parakh 🌾

**Just-in-Time Harvest Decision App** - A smart farming assistant that helps farmers make data-driven decisions about when to sell or store their produce for maximum profit.

## 🚀 Quick Start

```bash
# Install dependencies
flutter pub get

# Run on connected device/emulator
flutter run
```

## 📱 App Flow

1. **Home Screen** - Scan Produce button + Voice Command
2. **Camera Screen** - Live preview with scanning overlay
3. **Processing** - Animated loading with status updates
4. **Decision Screen** - Quality analysis, market insights, STORE/SELL recommendation

## 📂 Project Structure

```
lib/
├── main.dart                    # App entry, theme, routes
├── models/
│   └── produce_item.dart        # Produce data model
├── screens/
│   ├── home_screen.dart         # Landing page with scan button
│   ├── camera_screen.dart       # Camera preview & capture
│   └── result_screen.dart       # Decision display
├── services/
│   ├── mock_data_service.dart   # Hardcoded demo data
│   ├── vision_service.dart      # TFLite integration (scaffolded)
│   └── voice_service.dart       # Speech-to-text (scaffolded)
└── utils/
    └── decision_engine.dart     # STORE/SELL logic
```

## 🧠 Decision Logic

```
profit_gain = (futurePrice - currentPrice) × 100kg - (storageCost × shelfLife × 100kg)

If profit_gain > ₹500 AND freshnessScore > 70%:
  → STORE (wait for better prices)
Else:
  → SELL NOW (at current market rate)
```

## 🔧 TODO: Production Enhancements

### Vision (TFLite)
- [ ] Train produce classification model
- [ ] Integrate freshness scoring
- [ ] Add defect detection

### Voice (Bhashini)
- [ ] Hindi speech recognition
- [ ] Regional language support
- [ ] Voice response synthesis

### Backend
- [ ] Agmarknet API for live prices
- [ ] Cold storage booking system
- [ ] Buyer marketplace integration

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `camera` | Live camera preview |
| `tflite_flutter` | On-device ML inference |
| `speech_to_text` | Voice commands |
| `provider` | State management |
| `google_fonts` | Poppins typography |
| `intl` | Number formatting |

## 🎨 Design

- **Primary Color**: `#2E7D32` (Green)
- **Font**: Poppins
- **Style**: Modern cards, gradients, glassmorphism

---

Built with ❤️ for Indian Farmers | Hackathon MVP
