import SwiftUI

/// Searchable Specialty Coffee Encyclopedia: Espresso Drinks Atlas, Origins Guide, Brew Ratios, and Barista Glossary.
struct ReferenceTabView: View {
    enum AtlasSection: String, CaseIterable, Identifiable {
        case drinks = "Drinks"
        case origins = "Origins"
        case ratios = "Ratios"
        case glossary = "Glossary"
        var id: String { rawValue }
    }

    let onLoadInBrewLab: (BrewMethod) -> Void

    @State private var section: AtlasSection = .drinks
    @State private var searchText: String = ""

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.canvas.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 14) {
                        Picker("Atlas Section", selection: $section) {
                            ForEach(AtlasSection.allCases) { s in
                                Text(s.rawValue).tag(s)
                            }
                        }
                        .pickerStyle(.segmented)
                        .onChange(of: section) { _ in
                            SoundManager.shared.playTap()
                            HapticsManager.shared.selection()
                        }

                        // Search bar
                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(AppTheme.textMuted)
                            TextField("Search \(section.rawValue.lowercased())...", text: $searchText)
                                .font(.system(size: 14.5, weight: .medium, design: .rounded))
                                .autocorrectionDisabled()
                            if !searchText.isEmpty {
                                Button {
                                    searchText = ""
                                } label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(AppTheme.textMuted)
                                }
                            }
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(AppTheme.border, lineWidth: 1.2)
                        )

                        switch section {
                        case .drinks:
                            drinksList
                        case .origins:
                            originsList
                        case .ratios:
                            ratiosList
                        case .glossary:
                            glossaryList
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                    .frame(maxWidth: 680)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle("Coffee Atlas")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var query: String {
        searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    // MARK: - 1. Espresso Drinks Atlas

    private var drinksList: some View {
        let items = CoffeeKnowledgeCatalog.espressoDrinks.filter { d in
            query.isEmpty
                || d.name.lowercased().contains(query)
                || d.flavorProfile.lowercased().contains(query)
                || d.milkTexture.lowercased().contains(query)
        }

        return LazyVStack(spacing: 12) {
            ForEach(items) { drink in
                HStack(alignment: .top, spacing: 14) {
                    EspressoDrinkCupView(drink: drink, height: 118)
                        .frame(width: 96)

                    VStack(alignment: .leading, spacing: 5) {
                        Text(drink.name)
                            .font(.system(size: 16.5, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                        Text(drink.italianOrigin)
                            .font(.system(size: 11.5, weight: .semibold, design: .rounded))
                            .foregroundColor(AppTheme.cremaDeep)

                        HStack(spacing: 6) {
                            CoffeePill(text: drink.servingSize, tint: AppTheme.espresso)
                        }

                        Text("Ratio: \(drink.ratioLabel)")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)

                        Text(drink.flavorProfile)
                            .font(.system(size: 12.5, weight: .medium, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)

                        Text("Tip: \(drink.orderingTip)")
                            .font(.system(size: 11.5, weight: .semibold, design: .rounded))
                            .foregroundColor(AppTheme.sageDeep)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    Spacer(minLength: 0)
                }
                .cafeCard(padding: 14, cornerRadius: 20)
            }
        }
    }

    // MARK: - 2. Origins & Terroir Guide

    private var originsList: some View {
        let items = CoffeeKnowledgeCatalog.originProfiles.filter { o in
            query.isEmpty
                || o.country.lowercased().contains(query)
                || o.regionHighlight.lowercased().contains(query)
                || o.tastingNotes.joined(separator: " ").lowercased().contains(query)
                || o.beltZone.lowercased().contains(query)
        }

        return LazyVStack(spacing: 12) {
            ForEach(items) { origin in
                let tint = Color(hex: origin.accentHex)
                VStack(alignment: .leading, spacing: 9) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(origin.country)
                                .font(.system(size: 18, weight: .heavy, design: .rounded))
                                .foregroundColor(AppTheme.textPrimary)
                            Text(origin.regionHighlight)
                                .font(.system(size: 12.5, weight: .bold, design: .rounded))
                                .foregroundColor(tint)
                        }
                        Spacer()
                        CoffeePill(text: origin.beltZone, tint: tint, icon: "globe.americas.fill")
                    }

                    HStack(spacing: 10) {
                        Label(origin.elevationMeters, systemImage: "mountain.2.fill")
                        Label(origin.dominantProcess, systemImage: "sun.max.fill")
                    }
                    .font(.system(size: 11.5, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)

                    Text(origin.characterSummary)
                        .font(.system(size: 13.5, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Flagship Varietals: \(origin.flagshipVarietals)")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 6) {
                            ForEach(origin.tastingNotes, id: \.self) { note in
                                Text(note)
                                    .font(.system(size: 11.5, weight: .bold, design: .rounded))
                                    .foregroundColor(tint)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 5)
                                    .background(tint.opacity(0.11))
                                    .clipShape(Capsule())
                            }
                        }
                    }
                }
                .cafeCard(padding: 15, cornerRadius: 20)
            }
        }
    }

    // MARK: - 3. Brew Ratios & Grind Cheat Sheet

    private var ratiosList: some View {
        let items = BrewMethod.allCases.filter { m in
            query.isEmpty
                || m.rawValue.lowercased().contains(query)
                || m.styleTag.lowercased().contains(query)
                || m.cheatSheetGrind.lowercased().contains(query)
        }

        return LazyVStack(spacing: 12) {
            CoffeeDiagramCard(kind: .grindSpectrum)

            ForEach(items) { method in
                VStack(alignment: .leading, spacing: 9) {
                    HStack {
                        Image(systemName: method.symbolName)
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 38, height: 38)
                            .background(AppTheme.espresso)
                            .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))

                        VStack(alignment: .leading, spacing: 2) {
                            Text(method.rawValue)
                                .font(.system(size: 16.5, weight: .heavy, design: .rounded))
                                .foregroundColor(AppTheme.textPrimary)
                            Text(method.styleTag)
                                .font(.system(size: 11.5, weight: .semibold, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                        }
                        Spacer()

                        Button {
                            onLoadInBrewLab(method)
                        } label: {
                            HStack(spacing: 4) {
                                Text("Try Lab")
                                Image(systemName: "arrow.right")
                            }
                            .font(.system(size: 11.5, weight: .bold, design: .rounded))
                            .foregroundColor(AppTheme.cremaDeep)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(AppTheme.crema.opacity(0.14))
                            .clipShape(Capsule())
                        }
                    }

                    Text(method.cheatSheetSummary)
                        .font(.system(size: 13.5, weight: .bold, design: .monospaced))
                        .foregroundColor(AppTheme.espresso)
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(AppTheme.canvas)
                        .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))

                    Text("Grind Target: \(method.cheatSheetGrind)")
                        .font(.system(size: 12.5, weight: .semibold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                }
                .cafeCard(padding: 15, cornerRadius: 20)
            }
        }
    }

    // MARK: - 4. Barista English Glossary

    private var glossaryList: some View {
        let items = CoffeeKnowledgeCatalog.glossaryTerms.filter { g in
            query.isEmpty
                || g.term.lowercased().contains(query)
                || g.definition.lowercased().contains(query)
                || g.category.lowercased().contains(query)
        }

        return LazyVStack(spacing: 10) {
            ForEach(items) { item in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(item.term)
                            .font(.system(size: 16, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                        Spacer()
                        CoffeePill(text: item.category, tint: AppTheme.cremaDeep)
                    }
                    Text("/\(item.pronunciation)/")
                        .font(.system(size: 12, weight: .semibold, design: .monospaced))
                        .foregroundColor(AppTheme.textMuted)
                    Text(item.definition)
                        .font(.system(size: 13.5, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)
                    Text("“\(item.exampleUsage)”")
                        .font(.system(size: 12.5, weight: .medium, design: .rounded))
                        .italic()
                        .foregroundColor(AppTheme.sageDeep)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .cafeCard(padding: 14, cornerRadius: 18)
            }
        }
    }
}
