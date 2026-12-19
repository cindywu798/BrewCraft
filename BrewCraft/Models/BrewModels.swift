import Foundation

/// Core coffee brewing methods modeled in Brew Lab and Reference.
enum BrewMethod: String, CaseIterable, Identifiable, Codable, Hashable {
    case v60 = "V60 Pour-Over"
    case espresso = "Espresso"
    case frenchPress = "French Press"
    case aeroPress = "AeroPress"
    case chemex = "Chemex"
    case coldBrew = "Cold Brew"

    var id: String { rawValue }

    var shortName: String {
        switch self {
        case .v60: return "V60"
        case .espresso: return "Espresso"
        case .frenchPress: return "French Press"
        case .aeroPress: return "AeroPress"
        case .chemex: return "Chemex"
        case .coldBrew: return "Cold Brew"
        }
    }

    var symbolName: String {
        switch self {
        case .v60: return "drop.triangle.fill"
        case .espresso: return "flame.fill"
        case .frenchPress: return "cylinder.split.1x2.fill"
        case .aeroPress: return "arrow.down.circle.fill"
        case .chemex: return "hourglass"
        case .coldBrew: return "snowflake"
        }
    }

    var styleTag: String {
        switch self {
        case .v60: return "Percolation · Paper Filter"
        case .espresso: return "9-Bar Pressure · Concentrated"
        case .frenchPress: return "Full Immersion · Metal Mesh"
        case .aeroPress: return "Hybrid Immersion + Pressure"
        case .chemex: return "Percolation · Thick Paper"
        case .coldBrew: return "Cold Immersion · Low Acid"
        }
    }

    var idealGrindRange: ClosedRange<Double> {
        switch self {
        case .espresso: return 1.8...3.0
        case .aeroPress: return 3.6...5.4
        case .v60: return 4.4...6.0
        case .chemex: return 5.5...7.0
        case .frenchPress: return 7.2...8.8
        case .coldBrew: return 8.2...9.8
        }
    }

    var idealTempC: ClosedRange<Double> {
        switch self {
        case .espresso: return 90...94
        case .v60: return 91...96
        case .chemex: return 92...96
        case .aeroPress: return 85...94
        case .frenchPress: return 92...96
        case .coldBrew: return 16...24
        }
    }

    var idealRatio: ClosedRange<Double> {
        switch self {
        case .espresso: return 1.8...2.4
        case .aeroPress: return 12.0...16.0
        case .v60: return 15.0...17.0
        case .chemex: return 15.5...17.0
        case .frenchPress: return 14.0...16.5
        case .coldBrew: return 7.0...10.0
        }
    }

    var idealTimeSeconds: ClosedRange<Double> {
        switch self {
        case .espresso: return 25...33
        case .aeroPress: return 90...150
        case .v60: return 155...210
        case .chemex: return 210...285
        case .frenchPress: return 240...360
        case .coldBrew: return 43200...57600 // 12-16 hours
        }
    }

    var defaultParameters: BrewParameters {
        switch self {
        case .v60:
            return BrewParameters(method: .v60, roast: .light, grindSetting: 5.2, waterTempC: 94, ratio: 16.0, brewTimeSeconds: 180)
        case .espresso:
            return BrewParameters(method: .espresso, roast: .medium, grindSetting: 2.3, waterTempC: 93, ratio: 2.0, brewTimeSeconds: 29)
        case .frenchPress:
            return BrewParameters(method: .frenchPress, roast: .medium, grindSetting: 8.0, waterTempC: 94, ratio: 15.0, brewTimeSeconds: 270)
        case .aeroPress:
            return BrewParameters(method: .aeroPress, roast: .medium, grindSetting: 4.5, waterTempC: 90, ratio: 14.0, brewTimeSeconds: 120)
        case .chemex:
            return BrewParameters(method: .chemex, roast: .light, grindSetting: 6.2, waterTempC: 94, ratio: 16.0, brewTimeSeconds: 240)
        case .coldBrew:
            return BrewParameters(method: .coldBrew, roast: .dark, grindSetting: 9.0, waterTempC: 20, ratio: 8.0, brewTimeSeconds: 50400)
        }
    }

    var ratioRange: ClosedRange<Double> {
        switch self {
        case .espresso: return 1.2...3.5
        case .coldBrew: return 5.0...14.0
        default: return 10.0...20.0
        }
    }

    var tempRange: ClosedRange<Double> {
        switch self {
        case .coldBrew: return 4.0...28.0
        default: return 80.0...100.0
        }
    }

    var timeRange: ClosedRange<Double> {
        switch self {
        case .espresso: return 12.0...50.0
        case .aeroPress: return 45.0...240.0
        case .v60: return 90.0...300.0
        case .chemex: return 120.0...390.0
        case .frenchPress: return 120.0...480.0
        case .coldBrew: return 21600.0...86400.0 // 6h to 24h
        }
    }

    var cheatSheetGrind: String {
        switch self {
        case .espresso: return "Fine (200–350 μm · Powdered sugar)"
        case .aeroPress: return "Medium-Fine (450–650 μm · Table salt)"
        case .v60: return "Medium-Fine (550–750 μm · Fine sand)"
        case .chemex: return "Medium-Coarse (750–900 μm · Kosher salt)"
        case .frenchPress: return "Coarse (950–1200 μm · Sea salt)"
        case .coldBrew: return "Extra Coarse (1200+ μm · Cracked pepper)"
        }
    }

    var cheatSheetSummary: String {
        switch self {
        case .espresso: return "18g in → 36g out · 93°C · 25–32s"
        case .v60: return "15g → 240g water (1:16) · 93–96°C · 2:45–3:15"
        case .chemex: return "30g → 480g water (1:16) · 94°C · 3:45–4:30"
        case .aeroPress: return "15g → 210g water (1:14) · 88–93°C · 2:00"
        case .frenchPress: return "20g → 300g water (1:15) · 94°C · 4:00–5:00"
        case .coldBrew: return "100g → 800g cold water (1:8) · 12–16 hrs"
        }
    }
}

/// Coffee roast degree impacting solubility, acidity, and roast aromatics.
enum RoastLevel: String, CaseIterable, Identifiable, Codable, Hashable {
    case light = "Light"
    case medium = "Medium"
    case dark = "Dark"

    var id: String { rawValue }

    var notesSummary: String {
        switch self {
        case .light: return "Vibrant acidity, floral & fruit origin clarity, denser bean"
        case .medium: return "Balanced caramel sweetness, chocolate body, gentle citrus"
        case .dark: return "Bittersweet cocoa, smoky roast oils, low acidity, high solubility"
        }
    }

    var colorHex: UInt32 {
        switch self {
        case .light: return 0xC68B59
        case .medium: return 0x8B522E
        case .dark: return 0x3D2316
        }
    }
}

/// Coffee cherry post-harvest processing method.
enum ProcessMethod: String, CaseIterable, Identifiable, Codable, Hashable {
    case washed = "Washed"
    case natural = "Natural"
    case honey = "Honey"
    case anaerobic = "Anaerobic"
    case wetHulled = "Wet-Hulled"

    var id: String { rawValue }

    var flavorSignature: String {
        switch self {
        case .washed: return "Crisp clarity, sparkling acidity, clean tea-like finish"
        case .natural: return "Juicy berry jam, tropical fruit, winey syrupy body"
        case .honey: return "Ripe stone fruit, brown sugar sweetness, silky balance"
        case .anaerobic: return "Cinnamon spice, boozy tropical esters, intense aromatics"
        case .wetHulled: return "Earthy cedar, savory spice, heavy syrupy mouthfeel"
        }
    }
}

/// Complete brew configuration input into BrewSimulationEngine.
struct BrewParameters: Equatable, Hashable {
    var method: BrewMethod
    var roast: RoastLevel
    var grindSetting: Double // 1.0 (Extra Fine) ... 10.0 (Extra Coarse)
    var waterTempC: Double
    var ratio: Double // 1 : ratio
    var brewTimeSeconds: Double
}

/// Extraction quality classification on the Brewing Control Chart.
enum BrewZone: String, Hashable {
    case idealSweetSpot = "Ideal Sweet Spot"
    case underExtractedWeak = "Under-Extracted & Thin"
    case underExtractedStrong = "Sour & Sharp (Under-Extracted)"
    case overExtractedWeak = "Hollow & Astringent"
    case overExtractedStrong = "Bitter & Heavy (Over-Extracted)"
    case balancedWeak = "Clean but Mild"
    case balancedStrong = "Rich & Intense"

    var isIdeal: Bool { self == .idealSweetSpot }

    var badgeHex: UInt32 {
        switch self {
        case .idealSweetSpot: return 0x3B7A57
        case .balancedWeak, .balancedStrong: return 0xC67B38
        case .underExtractedWeak, .underExtractedStrong: return 0xD99B26
        case .overExtractedWeak, .overExtractedStrong: return 0xB8434A
        }
    }
}

/// Computed physics & sensory output from BrewSimulationEngine.
struct BrewSimulationResult: Equatable {
    let extractionYield: Double // Typically 14% .. 26% (ideal 18..22)
    let tdsPercent: Double      // Filter: 1.0..1.7, Espresso: 7.0..12.0
    let zone: BrewZone
    let sweetness: Double       // 0...1
    let acidity: Double         // 0...1
    let bitterness: Double      // 0...1
    let body: Double            // 0...1
    let clarity: Double         // 0...1
    let cupScore: Int           // 60...98
    let tastingHeadline: String
    let diagnosis: String
    let baristaFix: String

    /// Normalized X (0...1) for Extraction Yield on compass (14% -> 0, 26% -> 1)
    var compassX: Double {
        min(max((extractionYield - 14.0) / 12.0, 0.04), 0.96)
    }

    /// Normalized Y (0...1) for Strength on compass (0 = Weak, 0.5 = Ideal, 1 = Strong)
    func compassY(for method: BrewMethod) -> Double {
        switch method {
        case .espresso:
            return min(max((tdsPercent - 6.0) / 7.0, 0.05), 0.95)
        case .coldBrew:
            return min(max((tdsPercent - 1.2) / 2.2, 0.05), 0.95)
        default:
            return min(max((tdsPercent - 0.85) / 0.95, 0.05), 0.95)
        }
    }
}

/// Interactive rescue mission inside the Brew Lab.
struct DialInChallenge: Identifiable, Hashable {
    let id: String
    let title: String
    let customerStory: String
    let targetSummary: String
    let xpReward: Int
    let startingParams: BrewParameters
}

/// One step in a guided pour-over / brew recipe timer.
struct BrewRecipeStep: Identifiable, Hashable {
    let id: String
    let title: String
    let instruction: String
    let startSecond: Int
    let endSecond: Int
    /// Cumulative water fraction of total brew water (0.0 ... 1.0)
    let cumulativeWaterFraction: Double
}

/// Guided brew timer recipe that scales dynamically by coffee dose.
struct BrewRecipeTemplate: Identifiable, Hashable {
    let id: String
    let name: String
    let method: BrewMethod
    let subtitle: String
    let defaultDoseGrams: Double
    let minDoseGrams: Double
    let maxDoseGrams: Double
    let ratio: Double
    let waterTempC: Int
    let grindLabel: String
    let steps: [BrewRecipeStep]

    var totalSeconds: Int {
        steps.last?.endSecond ?? 180
    }
}

/// Flavor wheel top-level family with nested tasting notes.
struct FlavorFamily: Identifiable, Hashable {
    let id: String
    let name: String
    let colorHex: UInt32
    let iconName: String
    let overview: String
    let originDriver: String
    let notes: [FlavorNote]
}

struct FlavorNote: Identifiable, Hashable {
    let id: String
    let name: String
    let category: String
    let chemicalCause: String
    let classicOrigins: String
}

/// User-logged tasting note & SCA-style cupping scorecard.
struct TastingEntry: Identifiable, Codable, Hashable {
    let id: UUID
    var coffeeName: String
    var roaster: String
    var origin: String
    var process: ProcessMethod
    var roast: RoastLevel
    var brewMethod: BrewMethod
    var flavorTags: [String]
    var aromaScore: Int      // 1...10
    var acidityScore: Int    // 1...10
    var sweetnessScore: Int  // 1...10
    var bodyScore: Int       // 1...10
    var finishScore: Int     // 1...10
    var notes: String
    var date: Date

    /// SCA-inspired 100-point composite score (50 base + 5 axes * 10).
    var totalScore: Int {
        50 + aromaScore + acidityScore + sweetnessScore + bodyScore + finishScore
    }
}

/// Proportional layer inside an espresso drink cross-section diagram.
struct DrinkLayer: Identifiable, Hashable {
    let id: String
    let label: String
    let proportion: Double
    let colorHex: UInt32
    let isTextLight: Bool
}

/// Reference specification for a classic café drink.
struct EspressoDrinkSpec: Identifiable, Hashable {
    let id: String
    let name: String
    let italianOrigin: String
    let servingSize: String
    let ratioLabel: String
    let milkTexture: String
    let flavorProfile: String
    let orderingTip: String
    let layers: [DrinkLayer]
}

/// Reference guide for a classic coffee-producing origin.
struct OriginProfile: Identifiable, Hashable {
    let id: String
    let country: String
    let regionHighlight: String
    let beltZone: String
    let elevationMeters: String
    let dominantProcess: String
    let flagshipVarietals: String
    let tastingNotes: [String]
    let characterSummary: String
    let accentHex: UInt32
}

/// Coffee English glossary item.
struct GlossaryTerm: Identifiable, Hashable {
    let id: String
    let term: String
    let pronunciation: String
    let category: String
    let definition: String
    let exampleUsage: String
}
