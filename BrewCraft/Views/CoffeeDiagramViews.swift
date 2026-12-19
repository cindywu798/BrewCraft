import SwiftUI

/// Dispatcher rendering rich educational coffee diagrams inside lessons and reference cards.
struct CoffeeDiagramCard: View {
    let kind: CoffeeDiagramKind

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            switch kind {
            case .cherryAnatomy:
                CherryAnatomyDiagram()
            case .coffeeBelt:
                CoffeeBeltDiagram()
            case .processingComparison:
                ProcessingComparisonDiagram()
            case .roastCurve:
                RoastCurveDiagram()
            case .grindSpectrum:
                GrindSpectrumDiagram()
            case .extractionCompass:
                ExtractionCompassDiagram(
                    markerX: 0.50,
                    markerY: 0.50,
                    eyText: "20.0%",
                    tdsText: "1.35%",
                    zone: .idealSweetSpot,
                    method: .v60
                )
            case .espressoLayers:
                EspressoCompareDiagram()
            case .milkFoam:
                MilkFoamDiagram()
            case .cuppingProtocol:
                CuppingProtocolDiagram()
            }
        }
        .cafeCard(padding: 14, cornerRadius: 18)
    }
}

// MARK: - 1. Coffee Cherry Anatomy

struct CherryAnatomyDiagram: View {
    private let layers: [(String, String, Color)] = [
        ("Skin (Exocarp)", "Red/yellow fruit exterior (Cascara)", Color(hex: 0xB8434A)),
        ("Pulp & Mucilage", "Sweet pectin layer driving fermentation", Color(hex: 0xD99B26)),
        ("Parchment", "Protective papery endocarp hull", Color(hex: 0xD7C2A3)),
        ("Green Seeds (×2)", "Twin flat beans roasted into coffee", Color(hex: 0x4C8055))
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("CROSS-SECTION · INSIDE THE COFFEE CHERRY")
                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)

            HStack(spacing: 14) {
                ZStack {
                    Circle().fill(Color(hex: 0xB8434A)).frame(width: 108, height: 108)
                    Circle().fill(Color(hex: 0xE6AE45)).frame(width: 86, height: 86)
                    Circle().fill(Color(hex: 0xEDE0CC)).frame(width: 66, height: 66)
                    HStack(spacing: 4) {
                        Capsule()
                            .fill(Color(hex: 0x4C8055))
                            .frame(width: 21, height: 38)
                        Capsule()
                            .fill(Color(hex: 0x3D6E45))
                            .frame(width: 21, height: 38)
                    }
                }

                VStack(alignment: .leading, spacing: 7) {
                    ForEach(layers, id: \.0) { item in
                        HStack(alignment: .top, spacing: 7) {
                            Circle()
                                .fill(item.2)
                                .frame(width: 9, height: 9)
                                .padding(.top, 4)
                            VStack(alignment: .leading, spacing: 1) {
                                Text(item.0)
                                    .font(.system(size: 12, weight: .bold, design: .rounded))
                                    .foregroundColor(AppTheme.textPrimary)
                                Text(item.1)
                                    .font(.system(size: 11, weight: .medium, design: .rounded))
                                    .foregroundColor(AppTheme.textSecondary)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                }
            }
        }
    }
}

// MARK: - 2. The Coffee Belt

struct CoffeeBeltDiagram: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("THE COFFEE BELT · 23.5°N TO 23.5°S")
                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)

            VStack(spacing: 8) {
                beltRow(region: "Latin America", notes: "Chocolate · Hazelnut · Caramel", elev: "900–2,000m", tint: Color(hex: 0xC67B38))
                beltRow(region: "East Africa", notes: "Jasmine · Bergamot · Blueberry", elev: "1,600–2,200m", tint: Color(hex: 0xB8434A))
                beltRow(region: "Asia-Pacific", notes: "Sweet Cedar · Clove · Syrupy Body", elev: "1,100–1,650m", tint: Color(hex: 0x3B7A57))
            }
        }
    }

    private func beltRow(region: String, notes: String, elev: String, tint: Color) -> some View {
        HStack(spacing: 10) {
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .fill(tint)
                .frame(width: 6, height: 38)
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text(region)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Spacer()
                    Text(elev)
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .foregroundColor(tint)
                }
                Text(notes)
                    .font(.system(size: 11.5, weight: .medium, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)
            }
        }
        .padding(10)
        .background(AppTheme.canvas)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

// MARK: - 3. Processing Comparison

struct ProcessingComparisonDiagram: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("PROCESSING SPECTRUM · CLARITY VS. FRUIT BODY")
                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)

            HStack(spacing: 8) {
                processTile(title: "Washed", fruitKept: "0% Fruit", taste: "Crisp · Floral · Clean", tint: AppTheme.slate)
                processTile(title: "Honey", fruitKept: "Mucilage", taste: "Sweet · Peach · Silky", tint: AppTheme.honey)
                processTile(title: "Natural", fruitKept: "Whole Cherry", taste: "Berry Jam · Syrupy", tint: AppTheme.berry)
            }
        }
    }

    private func processTile(title: String, fruitKept: String, taste: String, tint: Color) -> some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.system(size: 13, weight: .heavy, design: .rounded))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
                .background(tint)
                .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
            Text(fruitKept)
                .font(.system(size: 10.5, weight: .bold, design: .rounded))
                .foregroundColor(tint)
            Text(taste)
                .font(.system(size: 10.5, weight: .medium, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(8)
        .frame(maxWidth: .infinity)
        .background(AppTheme.canvas)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

// MARK: - 4. Roast Curve Diagram

struct RoastCurveDiagram: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("ROAST CURVE · TEMPERATURE OVER 11 MINUTES")
                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)

            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(AppTheme.darkConsole)
                    .frame(height: 128)

                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height

                    // Curve path
                    Path { p in
                        p.move(to: CGPoint(x: w * 0.06, y: h * 0.78))
                        p.addCurve(
                            to: CGPoint(x: w * 0.92, y: h * 0.16),
                            control1: CGPoint(x: w * 0.34, y: h * 0.68),
                            control2: CGPoint(x: w * 0.65, y: h * 0.28)
                        )
                    }
                    .stroke(
                        LinearGradient(
                            colors: [Color(hex: 0x86B86C), Color(hex: 0xE0A44B), Color(hex: 0xD46838), Color(hex: 0x9C4024)],
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        style: StrokeStyle(lineWidth: 4, lineCap: .round)
                    )

                    // Milestone dots
                    roastMarker(label: "Dry\n150°C", x: w * 0.28, y: h * 0.66, color: Color(hex: 0x9AC97E))
                    roastMarker(label: "Maillard\n175°C", x: w * 0.52, y: h * 0.45, color: Color(hex: 0xE6AD54))
                    roastMarker(label: "1st Crack\n196°C", x: w * 0.73, y: h * 0.27, color: Color(hex: 0xEB7B42))
                    roastMarker(label: "2nd Crack\n224°C", x: w * 0.90, y: h * 0.17, color: Color(hex: 0xC9464E))
                }
                .frame(height: 128)
            }
        }
    }

    private func roastMarker(label: String, x: CGFloat, y: CGFloat, color: Color) -> some View {
        VStack(spacing: 3) {
            Circle()
                .fill(color)
                .frame(width: 10, height: 10)
                .overlay(Circle().stroke(Color.white, lineWidth: 1.5))
            Text(label)
                .font(.system(size: 9.5, weight: .bold, design: .rounded))
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.center)
                .fixedSize()
        }
        .position(x: x, y: y + 18)
    }
}

// MARK: - 5. Grind Size Spectrum

struct GrindSpectrumDiagram: View {
    private let stops: [(String, CGFloat, String)] = [
        ("Espresso", 2.5, "250 μm"),
        ("AeroPress", 4.0, "550 μm"),
        ("V60", 5.2, "650 μm"),
        ("Chemex", 6.5, "850 μm"),
        ("French Press", 8.2, "1050 μm"),
        ("Cold Brew", 10.0, "1300 μm")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("GRIND PARTICLE SPECTRUM · FINE TO EXTRA COARSE")
                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)

            HStack(alignment: .bottom, spacing: 6) {
                ForEach(stops, id: \.0) { item in
                    VStack(spacing: 5) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .fill(AppTheme.subtleSurface)
                                .frame(height: 46)
                            HStack(spacing: 3) {
                                Circle().fill(AppTheme.espresso).frame(width: item.1, height: item.1)
                                Circle().fill(AppTheme.cremaDeep).frame(width: item.1 * 0.85, height: item.1 * 0.85)
                                Circle().fill(AppTheme.espresso).frame(width: item.1 * 0.92, height: item.1 * 0.92)
                            }
                        }
                        Text(item.0)
                            .font(.system(size: 9.5, weight: .bold, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.75)
                        Text(item.2)
                            .font(.system(size: 9, weight: .semibold, design: .monospaced))
                            .foregroundColor(AppTheme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }
}

// MARK: - 6. Interactive Extraction Compass (Brewing Control Chart)

struct ExtractionCompassDiagram: View {
    let markerX: Double // 0...1 (EY 14%..26%)
    let markerY: Double // 0...1 (0=Weak, 1=Strong)
    let eyText: String
    let tdsText: String
    let zone: BrewZone
    let method: BrewMethod

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("BREWING CONTROL CHART")
                    .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)
                Spacer()
                Text("EY \(eyText) · TDS \(tdsText)")
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .foregroundColor(Color(hex: zone.badgeHex))
            }

            GeometryReader { geo in
                let w = geo.size.width
                let h = geo.size.height

                ZStack {
                    // Warm grid canvas
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(AppTheme.canvas)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(AppTheme.border, lineWidth: 1.2)
                        )

                    // Quadrant divider lines (EY 18% at 0.333, EY 22% at 0.667)
                    Path { p in
                        p.move(to: CGPoint(x: w * 0.333, y: 0))
                        p.addLine(to: CGPoint(x: w * 0.333, y: h))
                        p.move(to: CGPoint(x: w * 0.667, y: 0))
                        p.addLine(to: CGPoint(x: w * 0.667, y: h))
                        p.move(to: CGPoint(x: 0, y: h * 0.32))
                        p.addLine(to: CGPoint(x: w, y: h * 0.32))
                        p.move(to: CGPoint(x: 0, y: h * 0.68))
                        p.addLine(to: CGPoint(x: w, y: h * 0.68))
                    }
                    .stroke(AppTheme.border.opacity(0.9), style: StrokeStyle(lineWidth: 1, dash: [4, 4]))

                    // Ideal Sweet Spot green box (EY 18..22%, balanced TDS)
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(AppTheme.sage.opacity(0.16))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(AppTheme.sage.opacity(0.7), lineWidth: 1.5)
                        )
                        .frame(width: w * 0.334, height: h * 0.36)
                        .position(x: w * 0.50, y: h * 0.50)

                    // Zone labels
                    Text("SWEET\nSPOT")
                        .font(.system(size: 9.5, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.sageDeep)
                        .multilineTextAlignment(.center)
                        .position(x: w * 0.50, y: h * 0.50)

                    Text("SOUR / UNDER")
                        .font(.system(size: 9, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.honey)
                        .position(x: w * 0.165, y: h * 0.14)

                    Text("BITTER / OVER")
                        .font(.system(size: 9, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.berry)
                        .position(x: w * 0.835, y: h * 0.14)

                    Text("STRONG")
                        .font(.system(size: 8.5, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textMuted)
                        .position(x: w * 0.50, y: h * 0.12)

                    Text("WEAK / THIN")
                        .font(.system(size: 8.5, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textMuted)
                        .position(x: w * 0.50, y: h * 0.88)

                    // Live plotted cup marker
                    let px = min(max(markerX, 0.06), 0.94) * w
                    let py = (1.0 - min(max(markerY, 0.08), 0.92)) * h

                    ZStack {
                        Circle()
                            .fill(Color(hex: zone.badgeHex).opacity(0.24))
                            .frame(width: 30, height: 30)
                        Circle()
                            .fill(Color(hex: zone.badgeHex))
                            .frame(width: 15, height: 15)
                            .overlay(Circle().stroke(Color.white, lineWidth: 2.5))
                            .shadow(color: Color.black.opacity(0.2), radius: 4, y: 2)
                    }
                    .position(x: px, y: py)
                    .animation(.spring(response: 0.32, dampingFraction: 0.72), value: markerX)
                    .animation(.spring(response: 0.32, dampingFraction: 0.72), value: markerY)
                }
            }
            .frame(height: 156)

            HStack {
                Text("14% EY (Sour)")
                    .font(.system(size: 10, weight: .semibold, design: .rounded))
                    .foregroundColor(AppTheme.textMuted)
                Spacer()
                Text("18–22% Ideal · \(method.shortName)")
                    .font(.system(size: 10, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.sageDeep)
                Spacer()
                Text("26% EY (Bitter)")
                    .font(.system(size: 10, weight: .semibold, design: .rounded))
                    .foregroundColor(AppTheme.textMuted)
            }
        }
    }
}

// MARK: - 7. Espresso Drink Layer Cross-Section

struct EspressoDrinkCupView: View {
    let drink: EspressoDrinkSpec
    var height: CGFloat = 112

    var body: some View {
        VStack(spacing: 0) {
            ForEach(drink.layers) { layer in
                ZStack {
                    Rectangle()
                        .fill(Color(hex: layer.colorHex))
                    Text(layer.label)
                        .font(.system(size: 10, weight: .bold, design: .rounded))
                        .foregroundColor(layer.isTextLight ? .white : AppTheme.textPrimary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                        .padding(.horizontal, 6)
                }
                .frame(height: max(22, height * layer.proportion))
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(AppTheme.espresso.opacity(0.25), lineWidth: 2)
        )
    }
}

struct EspressoCompareDiagram: View {
    private let featuredIds = ["cortado", "flat_white", "cappuccino", "latte"]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("ESPRESSO + MILK RATIOS SIDE BY SIDE")
                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)

            let drinks = CoffeeKnowledgeCatalog.espressoDrinks.filter { featuredIds.contains($0.id) }
            HStack(alignment: .bottom, spacing: 8) {
                ForEach(drinks) { drink in
                    VStack(spacing: 5) {
                        VStack(spacing: 0) {
                            ForEach(drink.layers) { layer in
                                Rectangle()
                                    .fill(Color(hex: layer.colorHex))
                                    .frame(height: max(8, 76 * layer.proportion))
                            }
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(AppTheme.espresso.opacity(0.25), lineWidth: 1.5)
                        )
                        Text(drink.name.replacingOccurrences(of: "Caffè ", with: ""))
                            .font(.system(size: 10.5, weight: .bold, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                        Text(drink.servingSize.components(separatedBy: " ").prefix(2).joined(separator: " "))
                            .font(.system(size: 9.5, weight: .semibold, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }
}

// MARK: - 8. Milk Steaming Temperature Zones

struct MilkFoamDiagram: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("MILK STEAMING TEMPERATURE ZONES")
                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)

            HStack(spacing: 6) {
                tempZone(range: "4–37°C", title: "Stretch", desc: "Tiny air kisses", color: AppTheme.slate)
                tempZone(range: "37–60°C", title: "Vortex", desc: "Silky sweet spot", color: AppTheme.sage)
                tempZone(range: "70°C+", title: "Scalded", desc: "Burnt & flat", color: AppTheme.berry)
            }
        }
    }

    private func tempZone(range: String, title: String, desc: String, color: Color) -> some View {
        VStack(spacing: 4) {
            Text(range)
                .font(.system(size: 11, weight: .heavy, design: .monospaced))
                .foregroundColor(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(color)
                .clipShape(Capsule())
            Text(title)
                .font(.system(size: 12.5, weight: .bold, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)
            Text(desc)
                .font(.system(size: 10.5, weight: .medium, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(9)
        .frame(maxWidth: .infinity)
        .background(AppTheme.canvas)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

// MARK: - 9. SCA Cupping Protocol

struct CuppingProtocolDiagram: View {
    private let steps: [(String, String, String)] = [
        ("0:00", "Fragrance", "Smell dry grounds"),
        ("0:30", "Pour 93°C", "Steep 1:18 crust"),
        ("4:00", "Break Crust", "Push 3× & smell"),
        ("10:00+", "Slurp Cool", "Hot → Warm → Cool")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("SCA CUPPING TABLE TIMELINE")
                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)

            HStack(spacing: 6) {
                ForEach(steps, id: \.0) { s in
                    VStack(spacing: 4) {
                        Text(s.0)
                            .font(.system(size: 10.5, weight: .heavy, design: .monospaced))
                            .foregroundColor(AppTheme.cremaDeep)
                        Text(s.1)
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                            .multilineTextAlignment(.center)
                        Text(s.2)
                            .font(.system(size: 9.5, weight: .medium, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                            .multilineTextAlignment(.center)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(7)
                    .frame(maxWidth: .infinity)
                    .background(AppTheme.canvas)
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                }
            }
        }
    }
}
