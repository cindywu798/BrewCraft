import Foundation

/// Deterministic coffee extraction physics engine computing Extraction Yield (EY %), TDS %, Brewing Control Chart zone, and sensory profile.
enum BrewSimulationEngine {
    static func simulate(_ params: BrewParameters) -> BrewSimulationResult {
        let method = params.method

        // 1. Ideal midpoints for chosen method
        let midGrind = (method.idealGrindRange.lowerBound + method.idealGrindRange.upperBound) * 0.5
        let midTemp = (method.idealTempC.lowerBound + method.idealTempC.upperBound) * 0.5
        let midRatio = (method.idealRatio.lowerBound + method.idealRatio.upperBound) * 0.5
        let midTime = (method.idealTimeSeconds.lowerBound + method.idealTimeSeconds.upperBound) * 0.5

        // 2. Roast solubility offset: light roasts are denser (harder to extract), dark roasts are porous (extract faster)
        let roastOffset: Double
        switch params.roast {
        case .light: roastOffset = -1.15
        case .medium: roastOffset = 0.0
        case .dark: roastOffset = 1.45
        }

        // 3. Contribution of Grind (finer grind = lower number = higher EY)
        let grindDelta = (midGrind - params.grindSetting) * (method == .espresso ? 2.1 : 1.55)

        // 4. Contribution of Temperature
        let tempScale = method == .coldBrew ? 0.14 : 0.28
        let tempDelta = (params.waterTempC - midTemp) * tempScale

        // 5. Contribution of Contact Time
        let timeNormDelta = (params.brewTimeSeconds - midTime) / max(midTime, 1.0)
        let timeDelta = timeNormDelta * (method == .espresso ? 5.8 : 4.2)

        // 6. Contribution of Brew Ratio (more water per gram extracts slightly more solids while lowering TDS)
        let ratioNormDelta = (params.ratio - midRatio) / max(midRatio, 1.0)
        let ratioEYDelta = ratioNormDelta * (method == .espresso ? 4.5 : 2.6)

        let rawEY = 20.0 + roastOffset + grindDelta + tempDelta + timeDelta + ratioEYDelta
        let extractionYield = min(max(rawEY, 13.5), 26.8)

        // 7. Strength (TDS %) computed realistically from EY and Ratio (accounting for ~2g water retention per g coffee in filter/immersion)
        let tdsPercent: Double
        switch method {
        case .espresso:
            // Espresso yield is liquid beverage weight directly: TDS ≈ EY / ratio
            tdsPercent = min(max(extractionYield / max(params.ratio, 0.8), 4.5), 14.5)
        case .coldBrew:
            let effectiveBeverageRatio = max(params.ratio - 1.9, 2.5)
            tdsPercent = min(max(extractionYield / effectiveBeverageRatio, 1.0), 4.0)
        default:
            let effectiveBeverageRatio = max(params.ratio - 2.0, 5.0)
            tdsPercent = min(max(extractionYield / effectiveBeverageRatio, 0.75), 2.15)
        }

        // 8. Classify Brewing Control Chart Zone
        let idealTDS: ClosedRange<Double>
        switch method {
        case .espresso: idealTDS = 8.0...11.2
        case .coldBrew: idealTDS = 2.0...3.2
        default: idealTDS = 1.15...1.52
        }

        let isUnderEY = extractionYield < 18.0
        let isOverEY = extractionYield > 22.0
        let isWeak = tdsPercent < idealTDS.lowerBound
        let isStrong = tdsPercent > idealTDS.upperBound

        let zone: BrewZone
        if isUnderEY {
            zone = isWeak ? .underExtractedWeak : .underExtractedStrong
        } else if isOverEY {
            zone = isWeak ? .overExtractedWeak : .overExtractedStrong
        } else if isWeak {
            zone = .balancedWeak
        } else if isStrong {
            zone = .balancedStrong
        } else {
            zone = .idealSweetSpot
        }

        // 9. Compute 5-axis Sensory Profile (0.1 ... 1.0)
        let distFromIdealEY = abs(extractionYield - 20.0)
        let sweetness = clamp01(0.92 - distFromIdealEY * 0.11 + (params.roast == .medium ? 0.05 : 0.0))

        let roastAcidityBase: Double = (params.roast == .light ? 0.82 : (params.roast == .medium ? 0.58 : 0.30))
        let methodAcidityMod: Double = (method == .coldBrew ? -0.22 : (method == .v60 || method == .chemex ? 0.08 : 0.0))
        let acidity = clamp01(roastAcidityBase + methodAcidityMod + (20.0 - extractionYield) * 0.075)

        let roastBitterBase: Double = (params.roast == .dark ? 0.42 : (params.roast == .medium ? 0.22 : 0.12))
        let bitterness = clamp01(roastBitterBase + max(0.0, extractionYield - 19.5) * 0.14)

        let methodBodyBase: Double
        switch method {
        case .espresso: methodBodyBase = 0.88
        case .frenchPress: methodBodyBase = 0.78
        case .coldBrew: methodBodyBase = 0.72
        case .aeroPress: methodBodyBase = 0.62
        case .v60: methodBodyBase = 0.46
        case .chemex: methodBodyBase = 0.38
        }
        let strengthBodyBoost = (midRatio - params.ratio) / max(midRatio, 1.0) * 0.35
        let body = clamp01(methodBodyBase + strengthBodyBoost + (params.roast == .dark ? 0.08 : 0.0))

        let methodClarityBase: Double
        switch method {
        case .chemex: methodClarityBase = 0.92
        case .v60: methodClarityBase = 0.86
        case .aeroPress: methodClarityBase = 0.76
        case .coldBrew: methodClarityBase = 0.66
        case .espresso: methodClarityBase = 0.58
        case .frenchPress: methodClarityBase = 0.48
        }
        let clarityPenalty = distFromIdealEY * 0.07 + (params.roast == .dark ? 0.12 : 0.0)
        let clarity = clamp01(methodClarityBase - clarityPenalty)

        // 10. Composite Cup Score (62 ... 97)
        let tdsMid = (idealTDS.lowerBound + idealTDS.upperBound) * 0.5
        let tdsHalfSpan = max((idealTDS.upperBound - idealTDS.lowerBound) * 0.5, 0.1)
        let tdsDeviation = abs(tdsPercent - tdsMid) / tdsHalfSpan
        let rawScore = 95.0 - distFromIdealEY * 4.8 - max(0.0, tdsDeviation - 0.8) * 5.2
        let cupScore = Int(min(max(rawScore.rounded(), 62), 97))

        // 11. Human-readable Barista Tasting Diagnosis & Fix
        let (headline, diagnosis, fix) = buildAdvice(
            params: params,
            ey: extractionYield,
            tds: tdsPercent,
            zone: zone,
            midGrind: midGrind,
            midTemp: midTemp,
            midRatio: midRatio,
            midTime: midTime
        )

        return BrewSimulationResult(
            extractionYield: extractionYield,
            tdsPercent: tdsPercent,
            zone: zone,
            sweetness: sweetness,
            acidity: acidity,
            bitterness: bitterness,
            body: body,
            clarity: clarity,
            cupScore: cupScore,
            tastingHeadline: headline,
            diagnosis: diagnosis,
            baristaFix: fix
        )
    }

    private static func clamp01(_ value: Double) -> Double {
        min(max(value, 0.08), 0.98)
    }

    private static func buildAdvice(
        params: BrewParameters,
        ey: Double,
        tds: Double,
        zone: BrewZone,
        midGrind: Double,
        midTemp: Double,
        midRatio: Double,
        midTime: Double
    ) -> (String, String, String) {
        switch zone {
        case .idealSweetSpot:
            let roastNote: String
            switch params.roast {
            case .light: roastNote = "Vibrant floral & fruit aromatics glide cleanly into ripe sweetness."
            case .medium: roastNote = "Caramel sweetness, silky chocolate, and gentle citrus sit in total harmony."
            case .dark: roastNote = "Velvety bittersweet cocoa and toasted nuts shine with zero harsh ash."
            }
            return (
                "Balanced, Sweet & Dialed In!",
                roastNote,
                "Spot on! Lock in this recipe (EY \(String(format: "%.1f%%", ey)) · TDS \(String(format: "%.2f%%", tds))) or fine-tune ±1°C to personal taste."
            )

        case .underExtractedWeak, .underExtractedStrong:
            var tips: [String] = []
            if params.grindSetting > midGrind + 0.5 {
                tips.append("grind finer (lower setting)")
            }
            if params.waterTempC < midTemp - 2 && params.method != .coldBrew {
                tips.append("raise water temp toward \(Int(midTemp))°C")
            }
            if params.brewTimeSeconds < midTime * 0.85 {
                tips.append("extend brew time")
            }
            if params.method == .espresso && params.ratio < 1.8 {
                tips.append("pull a slightly longer 1:2 yield")
            }
            if tips.isEmpty {
                tips.append("grind finer or raise water temperature by 2°C")
            }
            let fixText = "To boost sweetness and tame sourness: " + tips.joined(separator: ", ") + "."
            let diag = zone == .underExtractedWeak
                ? "Tastes watery, grassy, and sharply sour—fast acids dissolved, but sweet sugars were left behind in the grounds."
                : "Tastes intense, salty, and puckeringly sour—concentrated but lacking balancing caramel sweetness."
            return ("Sharp & Under-Extracted", diag, fixText)

        case .overExtractedWeak, .overExtractedStrong:
            var tips: [String] = []
            if params.grindSetting < midGrind - 0.5 {
                tips.append("grind coarser (higher setting)")
            }
            if params.waterTempC > midTemp + 2 && params.method != .coldBrew {
                let targetTemp = params.roast == .dark ? 88 : Int(midTemp)
                tips.append("cool water down toward \(targetTemp)°C")
            }
            if params.brewTimeSeconds > midTime * 1.18 {
                tips.append("shorten contact time")
            }
            if params.method == .espresso && params.ratio > 2.4 {
                tips.append("tighten shot ratio closer to 1:2")
            }
            if tips.isEmpty {
                tips.append("grind coarser or cool your brew water slightly")
            }
            let fixText = "To clear dry bitterness: " + tips.joined(separator: ", ") + "."
            let diag = zone == .overExtractedWeak
                ? "Tastes hollow, thin, and dryly astringent—too much water stripped bitter woody tannins."
                : "Tastes heavy, bitter, and chalky on the finish—excess extraction pulled harsh dark tannins."
            return ("Bitter & Over-Extracted", diag, fixText)

        case .balancedWeak:
            return (
                "Clean Sweetness, Slightly Mild",
                "Flavor balance is lovely with no sour or bitter flaws, just a lighter tea-like concentration.",
                "Tighten your brew ratio slightly (less water per gram of coffee, closer to 1:\(String(format: "%.0f", midRatio))) for richer body."
            )

        case .balancedStrong:
            return (
                "Rich, Syrupy & Punchy",
                "Sweet and well-extracted with heavy intensity—great with milk, or slightly bold straight.",
                "Widen your brew ratio slightly (closer to 1:\(String(format: "%.1f", midRatio))) or add a tiny hot water bypass if you prefer lighter clarity."
            )
        }
    }

    static func grindMicronsLabel(for setting: Double) -> String {
        let microns = Int((150.0 + setting * 115.0).rounded())
        let texture: String
        switch setting {
        case ..<2.2: texture = "Extra Fine"
        case 2.2..<3.5: texture = "Espresso Fine"
        case 3.5..<5.6: texture = "Medium-Fine"
        case 5.6..<7.3: texture = "Medium-Coarse"
        case 7.3..<8.8: texture = "Coarse"
        default: texture = "Extra Coarse"
        }
        return "\(texture) (~\(microns) μm)"
    }

    static func formatBrewTime(_ seconds: Double, method: BrewMethod) -> String {
        if method == .coldBrew {
            let hrs = seconds / 3600.0
            return String(format: "%.1f hrs", hrs)
        }
        let total = Int(seconds.rounded())
        if total < 60 {
            return "\(total)s"
        }
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}
