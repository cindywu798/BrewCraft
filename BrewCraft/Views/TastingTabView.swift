import SwiftUI

/// Sensory Tasting Studio: Interactive Coffee Flavor Wheel Explorer + Personal SCA Tasting Journal.
struct TastingTabView: View {
    enum StudioTab: String, CaseIterable, Identifiable {
        case wheel = "Flavor Wheel"
        case journal = "Tasting Journal"
        var id: String { rawValue }
    }

    @EnvironmentObject private var store: AppStore
    @State private var activeTab: StudioTab = .wheel
    @State private var selectedFamily: FlavorFamily = CoffeeKnowledgeCatalog.flavorFamilies[0]
    @State private var showAddCupSheet: Bool = false

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.canvas.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        Picker("Tasting Studio", selection: $activeTab) {
                            ForEach(StudioTab.allCases) { tab in
                                Text(tab.rawValue).tag(tab)
                            }
                        }
                        .pickerStyle(.segmented)
                        .onChange(of: activeTab) { _ in
                            SoundManager.shared.playTap()
                            HapticsManager.shared.selection()
                        }

                        if activeTab == .wheel {
                            flavorWheelSection
                        } else {
                            journalSection
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                    .frame(maxWidth: 680)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle("Tasting Studio")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        SoundManager.shared.playTap()
                        showAddCupSheet = true
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "plus.circle.fill")
                            Text("Log Cup")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                        }
                        .foregroundColor(AppTheme.cremaDeep)
                    }
                }
            }
            .sheet(isPresented: $showAddCupSheet) {
                AddTastingEntrySheet { entry in
                    store.addTastingEntry(entry)
                    activeTab = .journal
                    SoundManager.shared.playVictory()
                    HapticsManager.shared.success()
                }
            }
        }
    }

    // MARK: - Interactive Radial Flavor Wheel

    private var flavorWheelSection: some View {
        let families = CoffeeKnowledgeCatalog.flavorFamilies

        return VStack(spacing: 16) {
            VStack(spacing: 12) {
                Text("TAP ANY WEDGE TO EXPLORE AROMA CHEMISTRY")
                    .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)

                InteractiveFlavorWheel(
                    families: families,
                    selectedId: selectedFamily.id,
                    onSelect: { family in
                        SoundManager.shared.playTap()
                        HapticsManager.shared.selection()
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.78)) {
                            selectedFamily = family
                        }
                    }
                )
                .frame(height: 254)

                // Quick selectable chips beneath wheel for accessibility & small screens
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 102), spacing: 7)], spacing: 7) {
                    ForEach(families) { fam in
                        let isSelected = fam.id == selectedFamily.id
                        let tint = Color(hex: fam.colorHex)
                        Button {
                            SoundManager.shared.playTap()
                            HapticsManager.shared.selection()
                            withAnimation(.spring(response: 0.28, dampingFraction: 0.8)) {
                                selectedFamily = fam
                            }
                        } label: {
                            HStack(spacing: 5) {
                                Circle()
                                    .fill(isSelected ? Color.white : tint)
                                    .frame(width: 8, height: 8)
                                Text(fam.name)
                                    .font(.system(size: 11.5, weight: .bold, design: .rounded))
                                    .lineLimit(1)
                            }
                            .foregroundColor(isSelected ? .white : AppTheme.textPrimary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 7)
                            .padding(.horizontal, 8)
                            .background(isSelected ? tint : AppTheme.canvas)
                            .clipShape(Capsule())
                            .overlay(
                                Capsule().stroke(isSelected ? tint : AppTheme.border, lineWidth: 1.1)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .cafeCard(padding: 16, cornerRadius: 22)

            // Selected Flavor Family Detail Card
            let accent = Color(hex: selectedFamily.colorHex)
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 10) {
                    Image(systemName: selectedFamily.iconName)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 42, height: 42)
                        .background(accent)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                    VStack(alignment: .leading, spacing: 2) {
                        Text("FLAVOR FAMILY")
                            .font(.system(size: 10, weight: .heavy, design: .rounded))
                            .foregroundColor(accent)
                        Text(selectedFamily.name)
                            .font(.system(size: 21, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                    }
                }

                Text(selectedFamily.overview)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary.opacity(0.9))
                    .fixedSize(horizontal: false, vertical: true)

                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "globe.americas.fill")
                        .foregroundColor(accent)
                        .padding(.top, 2)
                    Text("Where it comes from: \(selectedFamily.originDriver)")
                        .font(.system(size: 12.5, weight: .semibold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(11)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(accent.opacity(0.09))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                Text("SIGNATURE TASTING NOTES")
                    .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)
                    .padding(.top, 4)

                ForEach(selectedFamily.notes) { note in
                    VStack(alignment: .leading, spacing: 5) {
                        HStack {
                            Text(note.name)
                                .font(.system(size: 15, weight: .heavy, design: .rounded))
                                .foregroundColor(AppTheme.textPrimary)
                            Spacer()
                            CoffeePill(text: note.category, tint: accent)
                        }
                        Text(note.chemicalCause)
                            .font(.system(size: 12.5, weight: .medium, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                        Text("Classic Origins: \(note.classicOrigins)")
                            .font(.system(size: 11.5, weight: .bold, design: .rounded))
                            .foregroundColor(accent)
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(AppTheme.canvas)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
            }
            .cafeCard(padding: 16, cornerRadius: 22)
        }
    }

    // MARK: - Personal Tasting Journal

    private var journalSection: some View {
        VStack(spacing: 14) {
            Button {
                SoundManager.shared.playTap()
                showAddCupSheet = true
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "plus.circle.fill")
                    Text("Log a New Coffee Tasting (+20 XP)")
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(TactileButtonStyle(fill: AppTheme.espresso, shadow: AppTheme.espressoDeep))

            if store.tastingEntries.isEmpty {
                VStack(spacing: 10) {
                    BeanMascotView(mood: .happy, size: 78)
                    Text("Your Cupping Notebook Is Ready")
                        .font(.system(size: 17, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Text("Log beans you taste at cafés or home to train your palate with SCA-style 100-point scorecards.")
                        .font(.system(size: 13.5, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .padding(24)
                .frame(maxWidth: .infinity)
                .cafeCard()
            } else {
                ForEach(store.tastingEntries) { entry in
                    tastingEntryCard(entry)
                }
            }
        }
    }

    private func tastingEntryCard(_ entry: TastingEntry) -> some View {
        VStack(alignment: .leading, spacing: 11) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(entry.coffeeName)
                        .font(.system(size: 17, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Text("\(entry.roaster) · \(entry.origin)")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                }
                Spacer()
                VStack(spacing: 1) {
                    Text("\(entry.totalScore)")
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .foregroundColor(entry.totalScore >= 85 ? AppTheme.sageDeep : AppTheme.cremaDeep)
                    Text("SCA PTS")
                        .font(.system(size: 8.5, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textMuted)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(AppTheme.subtleSurface)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }

            HStack(spacing: 6) {
                CoffeePill(text: entry.process.rawValue, tint: AppTheme.berry)
                CoffeePill(text: "\(entry.roast.rawValue) Roast", tint: Color(hex: entry.roast.colorHex))
                CoffeePill(text: entry.brewMethod.shortName, tint: AppTheme.slate)
            }

            if !entry.flavorTags.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(entry.flavorTags, id: \.self) { tag in
                            Text(tag)
                                .font(.system(size: 11.5, weight: .bold, design: .rounded))
                                .foregroundColor(AppTheme.espresso)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(AppTheme.warmSand)
                                .clipShape(Capsule())
                        }
                    }
                }
            }

            // 5-axis mini scores
            HStack(spacing: 6) {
                miniScore("Aroma", entry.aromaScore)
                miniScore("Acid", entry.acidityScore)
                miniScore("Sweet", entry.sweetnessScore)
                miniScore("Body", entry.bodyScore)
                miniScore("Finish", entry.finishScore)
            }

            if !entry.notes.isEmpty {
                Text(entry.notes)
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            HStack {
                Text(entry.date, style: .date)
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundColor(AppTheme.textMuted)
                Spacer()
                Button {
                    SoundManager.shared.playTap()
                    withAnimation {
                        store.deleteTastingEntry(id: entry.id)
                    }
                } label: {
                    Image(systemName: "trash")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(AppTheme.textMuted)
                }
            }
        }
        .cafeCard(padding: 15, cornerRadius: 20)
    }

    private func miniScore(_ label: String, _ score: Int) -> some View {
        VStack(spacing: 2) {
            Text("\(score)")
                .font(.system(size: 13, weight: .heavy, design: .monospaced))
                .foregroundColor(AppTheme.textPrimary)
            Text(label)
                .font(.system(size: 9.5, weight: .bold, design: .rounded))
                .foregroundColor(AppTheme.textMuted)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 6)
        .background(AppTheme.canvas)
        .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
    }
}

// MARK: - Interactive Radial Flavor Wheel View

private struct InteractiveFlavorWheel: View {
    let families: [FlavorFamily]
    let selectedId: String
    let onSelect: (FlavorFamily) -> Void

    var body: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)
            let count = max(families.count, 1)
            let sliceDegrees = 360.0 / Double(count)

            ZStack {
                ForEach(Array(families.enumerated()), id: \.element.id) { idx, family in
                    let startDeg = Double(idx) * sliceDegrees - 90.0
                    let endDeg = startDeg + sliceDegrees
                    let isSelected = family.id == selectedId
                    let midRad = (startDeg + endDeg) * 0.5 * Double.pi / 180.0
                    let radius = size * 0.34
                    let labelX = size * 0.5 + CGFloat(cos(midRad)) * radius
                    let labelY = size * 0.5 + CGFloat(sin(midRad)) * radius

                    FlavorWedgeShape(
                        startAngle: .degrees(startDeg + 1.2),
                        endAngle: .degrees(endDeg - 1.2),
                        innerRatio: 0.34,
                        outerRatio: isSelected ? 0.99 : 0.91
                    )
                    .fill(Color(hex: family.colorHex).opacity(isSelected ? 1.0 : 0.82))
                    .overlay(
                        FlavorWedgeShape(
                            startAngle: .degrees(startDeg + 1.2),
                            endAngle: .degrees(endDeg - 1.2),
                            innerRatio: 0.34,
                            outerRatio: isSelected ? 0.99 : 0.91
                        )
                        .stroke(Color.white, lineWidth: isSelected ? 2.5 : 1.2)
                    )
                    .onTapGesture {
                        onSelect(family)
                    }

                    Image(systemName: family.iconName)
                        .font(.system(size: isSelected ? 15 : 13, weight: .bold))
                        .foregroundColor(.white)
                        .position(x: labelX, y: labelY)
                        .allowsHitTesting(false)
                }

                // Center medallion showing active family
                if let active = families.first(where: { $0.id == selectedId }) {
                    Circle()
                        .fill(Color.white)
                        .frame(width: size * 0.36, height: size * 0.36)
                        .shadow(color: AppTheme.espresso.opacity(0.12), radius: 6, y: 2)
                        .overlay(
                            VStack(spacing: 2) {
                                Image(systemName: active.iconName)
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(Color(hex: active.colorHex))
                                Text(active.name)
                                    .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                                    .foregroundColor(AppTheme.textPrimary)
                                    .multilineTextAlignment(.center)
                                    .lineLimit(2)
                                    .padding(.horizontal, 4)
                            }
                        )
                }
            }
            .frame(width: size, height: size)
            .position(x: geo.size.width * 0.5, y: geo.size.height * 0.5)
        }
    }
}

private struct FlavorWedgeShape: Shape {
    let startAngle: Angle
    let endAngle: Angle
    let innerRatio: CGFloat
    let outerRatio: CGFloat

    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let maxR = min(rect.width, rect.height) * 0.5
        let innerR = maxR * innerRatio
        let outerR = maxR * outerRatio

        var path = Path()
        path.addArc(center: center, radius: outerR, startAngle: startAngle, endAngle: endAngle, clockwise: false)
        path.addArc(center: center, radius: innerR, startAngle: endAngle, endAngle: startAngle, clockwise: true)
        path.closeSubpath()
        return path
    }
}

// MARK: - Log New Tasting Entry Sheet

private struct AddTastingEntrySheet: View {
    @Environment(\.dismiss) private var dismiss
    let onSave: (TastingEntry) -> Void

    @State private var coffeeName: String = ""
    @State private var roaster: String = ""
    @State private var origin: String = "Ethiopia"
    @State private var process: ProcessMethod = .washed
    @State private var roast: RoastLevel = .light
    @State private var brewMethod: BrewMethod = .v60
    @State private var selectedTags: Set<String> = ["Jasmine", "Caramel"]
    @State private var aromaScore: Double = 8
    @State private var acidityScore: Double = 8
    @State private var sweetnessScore: Double = 8
    @State private var bodyScore: Double = 8
    @State private var finishScore: Double = 8
    @State private var notes: String = ""

    private let suggestedTags: [String] = [
        "Jasmine", "Bergamot", "Blueberry", "Strawberry Jam", "White Peach",
        "Blood Orange", "Caramel", "Honey", "Milk Chocolate", "Dark Chocolate",
        "Toasted Hazelnut", "Cinnamon", "Black Tea", "Sweet Cedar", "Red Wine"
    ]

    private var compositeScore: Int {
        50 + Int(aromaScore) + Int(acidityScore) + Int(sweetnessScore) + Int(bodyScore) + Int(finishScore)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Coffee Details") {
                    TextField("Coffee Name (e.g., Guji Hambela)", text: $coffeeName)
                    TextField("Roaster or Café", text: $roaster)
                    TextField("Origin (e.g., Ethiopia, Colombia)", text: $origin)

                    Picker("Process", selection: $process) {
                        ForEach(ProcessMethod.allCases) { p in
                            Text(p.rawValue).tag(p)
                        }
                    }
                    Picker("Roast Level", selection: $roast) {
                        ForEach(RoastLevel.allCases) { r in
                            Text(r.rawValue).tag(r)
                        }
                    }
                    Picker("Brew Method", selection: $brewMethod) {
                        ForEach(BrewMethod.allCases) { m in
                            Text(m.rawValue).tag(m)
                        }
                    }
                }

                Section("Flavor Notes (Tap to Select)") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 98), spacing: 6)], spacing: 6) {
                        ForEach(suggestedTags, id: \.self) { tag in
                            let on = selectedTags.contains(tag)
                            Button {
                                SoundManager.shared.playTap()
                                if on {
                                    selectedTags.remove(tag)
                                } else {
                                    selectedTags.insert(tag)
                                }
                            } label: {
                                Text(tag)
                                    .font(.system(size: 11.5, weight: .bold, design: .rounded))
                                    .foregroundColor(on ? .white : AppTheme.textPrimary)
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 6)
                                    .frame(maxWidth: .infinity)
                                    .background(on ? AppTheme.espresso : AppTheme.subtleSurface)
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("SCA-Style Cupping Score: \(compositeScore) / 100") {
                    scoreRow("Fragrance & Aroma", value: $aromaScore)
                    scoreRow("Acidity Brightness", value: $acidityScore)
                    scoreRow("Sweetness", value: $sweetnessScore)
                    scoreRow("Body & Mouthfeel", value: $bodyScore)
                    scoreRow("Aftertaste / Finish", value: $finishScore)
                }

                Section("Tasting Impressions") {
                    TextField("Brew recipe, temperature, how it changed as it cooled...", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Log Coffee Tasting")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let trimmedName = coffeeName.trimmingCharacters(in: .whitespacesAndNewlines)
                        let entry = TastingEntry(
                            id: UUID(),
                            coffeeName: trimmedName.isEmpty ? "Untitled Specialty Cup" : trimmedName,
                            roaster: roaster.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Home Bar" : roaster,
                            origin: origin.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Single Origin" : origin,
                            process: process,
                            roast: roast,
                            brewMethod: brewMethod,
                            flavorTags: Array(selectedTags).sorted(),
                            aromaScore: Int(aromaScore),
                            acidityScore: Int(acidityScore),
                            sweetnessScore: Int(sweetnessScore),
                            bodyScore: Int(bodyScore),
                            finishScore: Int(finishScore),
                            notes: notes.trimmingCharacters(in: .whitespacesAndNewlines),
                            date: Date()
                        )
                        onSave(entry)
                        dismiss()
                    }
                    .fontWeight(.bold)
                }
            }
        }
    }

    private func scoreRow(_ title: String, value: Binding<Double>) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text(title)
                    .font(.system(size: 13.5, weight: .semibold, design: .rounded))
                Spacer()
                Text("\(Int(value.wrappedValue))/10")
                    .font(.system(size: 13, weight: .heavy, design: .monospaced))
                    .foregroundColor(AppTheme.cremaDeep)
            }
            Slider(value: value, in: 1...10, step: 1)
                .tint(AppTheme.cremaDeep)
        }
    }
}
