# BrewCraft — Specialty Coffee Mastery for iOS (English)

**BrewCraft** is a native SwiftUI iOS application (iOS 16+, zero third-party dependencies, 100% offline-first) designed to teach specialty coffee from seed to cup in crisp, idiomatic English.

## Highlights

- **8-Unit Academy (24 Lessons · 96 Interactive Questions)**
  - Seed to Cup Foundations · Harvest & Processing · Roasting Science · Extraction Physics · Manual Filter Brewing · Espresso Mechanics & Dialing In · Milk Science & Café Menu Craft · Sensory Cupping & Flavor Wheel.
  - Every lesson pairs a concise **Concept Briefing** (with Key Takeaways, Barista Pro Tip, In-the-Cup Example, and bespoke SwiftUI diagrams) with multi-format checks: **Concept Check**, **Barista Dial-In Scenarios**, **Fact or Myth**, and **Tap-to-Order Brew Sequence**.
- **Interactive Brew Lab**
  - **Extraction Physics Simulator**: Adjust Brew Method (V60, Espresso, French Press, AeroPress, Chemex, Cold Brew), Roast Profile, Grind Size, Water Temp, Brew Ratio, and Time to watch live **Extraction Yield (EY %)**, **Strength (TDS %)**, and your cup plotted on the **SCA Brewing Control Chart**, plus 5 interactive **Dial-In Rescue Challenges**.
  - **Guided Brew Timer & Ratio Calculator**: 6 scalable recipes (including Japanese Iced Flash Brew and Clean-Cup French Press) with dynamic gram scaling, live pour-stage prompts, procedural `AVAudioEngine` chimes, and tactile haptics.
- **Tasting Studio**
  - **Interactive Radial Coffee Flavor Wheel**: Tap across 9 flavor families and 36 tasting notes to learn aroma chemistry and classic origins.
  - **SCA-Style Tasting Journal**: Log cups with 5-axis cupping sliders (100-point score), flavor note tags, origin/process metadata, and local `UserDefaults` persistence.
- **Searchable Coffee Atlas**
  - Visual **Espresso Drinks Atlas** (10 classics with proportional layer cross-sections), **Origins & Terroir Guide** (10 regions), **Brew Ratios Cheat Sheet**, and **30-term Barista English Glossary** with pronunciation guides.
- **Automated TestFlight CI/CD**
  - Pre-configured GitHub Actions (`macos-15`) pipeline with Apple Cloud Signing, automatic Bundle ID registration (`com.cindy.BrewCraft`), auto-incremented TestFlight build numbers, and internal tester group provisioning.

## TestFlight CI Setup

Add these 3 GitHub Actions Repository Secrets (`Settings → Secrets and variables → Actions`):

- `ASC_ISSUER_ID`
- `ASC_KEY_ID`
- `ASC_API_KEY_P8` (raw PEM contents of your App Store Connect API `.p8` key)

Then push to `main` (or run **Build & Deploy to TestFlight** manually via `workflow_dispatch`).
