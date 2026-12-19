import Combine
import SwiftUI

/// Interactive Extraction Simulator ("Dial-In Lab") and Guided Pour-Over / Espresso Timer.
struct BrewLabTabView: View {
    enum LabMode: String, CaseIterable, Identifiable {
        case simulator = "Dial-In Simulator"
        case timer = "Brew Timer"
        var id: String { rawValue }
    }

    @EnvironmentObject private var store: AppStore
    @State private var mode: LabMode = .simulator

    // Simulator state
    @State private var params: BrewParameters = BrewMethod.v60.defaultParameters
    @State private var activeChallenge: DialInChallenge? = nil
    @State private var justSolvedChallenge: DialInChallenge? = nil
    @State private var showChallengesSheet: Bool = false

    // Guided Brew Timer state
    @State private var selectedRecipe: BrewRecipeTemplate = CoffeeKnowledgeCatalog.brewRecipes[0]
    @State private var coffeeDoseGrams: Double = CoffeeKnowledgeCatalog.brewRecipes[0].defaultDoseGrams
    @State private var elapsedSeconds: Int = 0
    @State private var isTimerRunning: Bool = false
    @State private var lastAnnouncedStepId: String = ""
    @State private var brewCompletedBanner: Bool = false

    private let timerTicker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var simResult: BrewSimulationResult {
        BrewSimulationEngine.simulate(params)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.canvas.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        Picker("Lab Mode", selection: $mode) {
                            ForEach(LabMode.allCases) { item in
                                Text(item.rawValue).tag(item)
                            }
                        }
                        .pickerStyle(.segmented)
                        .onChange(of: mode) { _ in
                            SoundManager.shared.playTap()
                            HapticsManager.shared.selection()
                        }

                        if mode == .simulator {
                            simulatorSection
                        } else {
                            timerSection
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                    .frame(maxWidth: 680)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle("Brew Lab")
            .navigationBarTitleDisplayMode(.large)
            .onAppear {
                consumePendingMethod()
            }
            .onChange(of: store.pendingLabMethod) { _ in
                consumePendingMethod()
            }
            .onReceive(timerTicker) { _ in
                guard isTimerRunning else { return }
                tickBrewTimer()
            }
            .sheet(isPresented: $showChallengesSheet) {
                dialInChallengesSheet
            }
        }
    }

    private func consumePendingMethod() {
        if let method = store.pendingLabMethod {
            mode = .simulator
            activeChallenge = nil
            justSolvedChallenge = nil
            params = method.defaultParameters
            store.pendingLabMethod = nil
        }
    }

    // MARK: - Mode 1: Extraction Simulator

    private var simulatorSection: some View {
        VStack(spacing: 14) {
            // Active challenge banner or Mission Picker button
            if let challenge = activeChallenge {
                activeChallengeCard(challenge)
            } else {
                Button {
                    SoundManager.shared.playTap()
                    showChallengesSheet = true
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "target")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 42, height: 42)
                            .background(AppTheme.cremaDeep)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Dial-In Rescue Challenges (\(store.profile.completedChallengeIds.count)/\(CoffeeKnowledgeCatalog.dialInChallenges.count))")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundColor(AppTheme.textPrimary)
                            Text("Fix real sour, bitter, or weak cups to earn bonus XP")
                                .font(.system(size: 12, weight: .medium, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(AppTheme.cremaDeep)
                    }
                    .cafeCard(padding: 13, cornerRadius: 18)
                }
                .buttonStyle(.plain)
            }

            // Method Picker Strip
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(BrewMethod.allCases) { m in
                        let isSelected = params.method == m
                        Button {
                            SoundManager.shared.playTap()
                            HapticsManager.shared.selection()
                            activeChallenge = nil
                            justSolvedChallenge = nil
                            params = m.defaultParameters
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: m.symbolName)
                                    .font(.system(size: 12, weight: .bold))
                                Text(m.shortName)
                                    .font(.system(size: 13, weight: .bold, design: .rounded))
                            }
                            .foregroundColor(isSelected ? .white : AppTheme.textPrimary)
                            .padding(.horizontal, 13)
                            .padding(.vertical, 9)
                            .background(isSelected ? AppTheme.espresso : Color.white)
                            .clipShape(Capsule())
                            .overlay(
                                Capsule().stroke(isSelected ? AppTheme.espresso : AppTheme.border, lineWidth: 1.2)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            // Live Brewing Control Chart Compass
            VStack(spacing: 12) {
                ExtractionCompassDiagram(
                    markerX: simResult.compassX,
                    markerY: simResult.compassY(for: params.method),
                    eyText: String(format: "%.1f%%", simResult.extractionYield),
                    tdsText: String(format: "%.2f%%", simResult.tdsPercent),
                    zone: simResult.zone,
                    method: params.method
                )

                // Live Verdict & Score Pill
                HStack(alignment: .center, spacing: 10) {
                    VStack(alignment: .leading, spacing: 3) {
                        HStack(spacing: 6) {
                            CoffeePill(
                                text: simResult.zone.rawValue,
                                tint: Color(hex: simResult.zone.badgeHex),
                                icon: simResult.zone.isIdeal ? "checkmark.seal.fill" : "exclamationmark.triangle.fill"
                            )
                        }
                        Text(simResult.tastingHeadline)
                            .font(.system(size: 16, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                    }
                    Spacer()
                    VStack(spacing: 1) {
                        Text("\(simResult.cupScore)")
                            .font(.system(size: 26, weight: .heavy, design: .rounded))
                            .foregroundColor(Color(hex: simResult.zone.badgeHex))
                        Text("CUP SCORE")
                            .font(.system(size: 8.5, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textMuted)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color(hex: simResult.zone.badgeHex).opacity(0.11))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }

                Text(simResult.diagnosis)
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)

                // Barista Diagnosis Advice
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "wand.and.stars")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(AppTheme.cremaDeep)
                        .padding(.top, 2)
                    Text(simResult.baristaFix)
                        .font(.system(size: 12.5, weight: .semibold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(11)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(AppTheme.subtleSurface)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .cafeCard(padding: 15, cornerRadius: 20)

            // Interactive Brew Controls
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("BREW PARAMETERS")
                        .font(.system(size: 11, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                    Spacer()
                    Button("Reset Ideal") {
                        SoundManager.shared.playTap()
                        HapticsManager.shared.tap()
                        params = params.method.defaultParameters
                    }
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.cremaDeep)
                }

                // Roast Level Selector
                VStack(alignment: .leading, spacing: 6) {
                    Text("Roast Profile")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    HStack(spacing: 8) {
                        ForEach(RoastLevel.allCases) { r in
                            let selected = params.roast == r
                            Button {
                                SoundManager.shared.playTap()
                                HapticsManager.shared.selection()
                                params.roast = r
                                evaluateActiveChallenge()
                            } label: {
                                HStack(spacing: 6) {
                                    Circle()
                                        .fill(Color(hex: r.colorHex))
                                        .frame(width: 11, height: 11)
                                    Text(r.rawValue)
                                        .font(.system(size: 13, weight: .bold, design: .rounded))
                                }
                                .foregroundColor(selected ? .white : AppTheme.textPrimary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(selected ? Color(hex: r.colorHex) : AppTheme.subtleSurface)
                                .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                // Grind Slider
                parameterSlider(
                    title: "Grind Size",
                    valueText: BrewSimulationEngine.grindMicronsLabel(for: params.grindSetting),
                    value: $params.grindSetting,
                    range: 1.0...10.0,
                    step: 0.1,
                    leftCaption: "1 Fine",
                    rightCaption: "10 Extra Coarse"
                )

                // Water Temp Slider
                parameterSlider(
                    title: "Water Temperature",
                    valueText: "\(Int(params.waterTempC.rounded()))°C (\(Int((params.waterTempC * 9 / 5 + 32).rounded()))°F)",
                    value: $params.waterTempC,
                    range: params.method.tempRange,
                    step: 1.0,
                    leftCaption: "\(Int(params.method.tempRange.lowerBound))°C",
                    rightCaption: "\(Int(params.method.tempRange.upperBound))°C"
                )

                // Brew Ratio Slider
                parameterSlider(
                    title: "Brew Ratio (Coffee : Water)",
                    valueText: String(format: "1 : %.1f", params.ratio),
                    value: $params.ratio,
                    range: params.method.ratioRange,
                    step: params.method == .espresso ? 0.1 : 0.5,
                    leftCaption: "Stronger",
                    rightCaption: "Lighter"
                )

                // Contact Time Slider
                parameterSlider(
                    title: "Total Brew Time",
                    valueText: BrewSimulationEngine.formatBrewTime(params.brewTimeSeconds, method: params.method),
                    value: $params.brewTimeSeconds,
                    range: params.method.timeRange,
                    step: params.method == .coldBrew ? 1800 : (params.method == .espresso ? 1 : 5),
                    leftCaption: "Faster",
                    rightCaption: "Longer"
                )
            }
            .cafeCard(padding: 15, cornerRadius: 20)

            // 5-Axis Sensory Profile Bars
            VStack(alignment: .leading, spacing: 10) {
                Text("PREDICTED SENSORY PROFILE")
                    .font(.system(size: 11, weight: .heavy, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)

                sensoryBar(label: "Sweetness", value: simResult.sweetness, color: AppTheme.honey)
                sensoryBar(label: "Acidity", value: simResult.acidity, color: AppTheme.berry)
                sensoryBar(label: "Bitterness", value: simResult.bitterness, color: AppTheme.espresso)
                sensoryBar(label: "Body", value: simResult.body, color: AppTheme.cremaDeep)
                sensoryBar(label: "Clarity", value: simResult.clarity, color: AppTheme.slate)
            }
            .cafeCard(padding: 15, cornerRadius: 20)
        }
    }

    private func parameterSlider(
        title: String,
        valueText: String,
        value: Binding<Double>,
        range: ClosedRange<Double>,
        step: Double,
        leftCaption: String,
        rightCaption: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(title)
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                Spacer()
                Text(valueText)
                    .font(.system(size: 12, weight: .heavy, design: .monospaced))
                    .foregroundColor(AppTheme.cremaDeep)
            }
            Slider(value: value, in: range, step: step)
                .tint(AppTheme.cremaDeep)
                .onChange(of: value.wrappedValue) { _ in
                    evaluateActiveChallenge()
                }
            HStack {
                Text(leftCaption)
                Spacer()
                Text(rightCaption)
            }
            .font(.system(size: 10, weight: .semibold, design: .rounded))
            .foregroundColor(AppTheme.textMuted)
        }
    }

    private func sensoryBar(label: String, value: Double, color: Color) -> some View {
        HStack(spacing: 10) {
            Text(label)
                .font(.system(size: 12.5, weight: .bold, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)
                .frame(width: 78, alignment: .leading)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(AppTheme.subtleSurface)
                    Capsule()
                        .fill(color)
                        .frame(width: max(8, geo.size.width * value))
                        .animation(.easeOut(duration: 0.22), value: value)
                }
            }
            .frame(height: 9)

            Text("\(Int((value * 100).rounded()))")
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .foregroundColor(AppTheme.textSecondary)
                .frame(width: 28, alignment: .trailing)
        }
    }

    private func activeChallengeCard(_ challenge: DialInChallenge) -> some View {
        let solved = justSolvedChallenge?.id == challenge.id || simResult.zone.isIdeal
        return VStack(alignment: .leading, spacing: 8) {
            HStack {
                CoffeePill(
                    text: solved ? "CHALLENGE SOLVED! +\(challenge.xpReward) XP" : "ACTIVE DIAL-IN MISSION",
                    tint: solved ? AppTheme.sage : AppTheme.berry,
                    icon: solved ? "checkmark.seal.fill" : "target"
                )
                Spacer()
                Button("Exit") {
                    activeChallenge = nil
                    justSolvedChallenge = nil
                }
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)
            }
            Text(challenge.title)
                .font(.system(size: 16, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)
            Text(solved ? "Incredible palate work! You rescued this brew right into the 18–22% Ideal Sweet Spot." : challenge.customerStory)
                .font(.system(size: 12.5, weight: .medium, design: .rounded))
                .foregroundColor(AppTheme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .background(solved ? AppTheme.sage.opacity(0.11) : AppTheme.berry.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(solved ? AppTheme.sage : AppTheme.berry.opacity(0.35), lineWidth: 1.5)
        )
    }

    private func evaluateActiveChallenge() {
        guard let challenge = activeChallenge else { return }
        if simResult.zone.isIdeal && justSolvedChallenge?.id != challenge.id {
            justSolvedChallenge = challenge
            store.completeDialInChallenge(challenge)
            SoundManager.shared.playVictory()
            HapticsManager.shared.success()
        }
    }

    private var dialInChallengesSheet: some View {
        NavigationStack {
            ZStack {
                AppTheme.canvas.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(CoffeeKnowledgeCatalog.dialInChallenges) { ch in
                            let done = store.profile.completedChallengeIds.contains(ch.id)
                            Button {
                                SoundManager.shared.playTap()
                                HapticsManager.shared.tap()
                                activeChallenge = ch
                                justSolvedChallenge = nil
                                params = ch.startingParams
                                showChallengesSheet = false
                            } label: {
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack {
                                        CoffeePill(text: ch.startingParams.method.shortName, tint: AppTheme.espresso)
                                        CoffeePill(text: "+\(ch.xpReward) XP", tint: AppTheme.cremaDeep)
                                        Spacer()
                                        if done {
                                            Image(systemName: "checkmark.seal.fill")
                                                .foregroundColor(AppTheme.sage)
                                        }
                                    }
                                    Text(ch.title)
                                        .font(.system(size: 16, weight: .heavy, design: .rounded))
                                        .foregroundColor(AppTheme.textPrimary)
                                    Text(ch.customerStory)
                                        .font(.system(size: 13, weight: .medium, design: .rounded))
                                        .foregroundColor(AppTheme.textSecondary)
                                        .multilineTextAlignment(.leading)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .cafeCard(padding: 15, cornerRadius: 18)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(16)
                }
            }
            .navigationTitle("Dial-In Challenges")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { showChallengesSheet = false }
                }
            }
        }
    }

    // MARK: - Mode 2: Guided Brew Timer & Ratio Calculator

    private var totalTargetWaterGrams: Int {
        Int((coffeeDoseGrams * selectedRecipe.ratio).rounded())
    }

    private var currentTimerStep: BrewRecipeStep {
        selectedRecipe.steps.first(where: { elapsedSeconds >= $0.startSecond && elapsedSeconds < $0.endSecond })
            ?? selectedRecipe.steps.last!
    }

    private var timerProgress: Double {
        guard selectedRecipe.totalSeconds > 0 else { return 0 }
        return min(Double(elapsedSeconds) / Double(selectedRecipe.totalSeconds), 1.0)
    }

    private var timerSection: some View {
        VStack(spacing: 14) {
            // Recipe horizontal chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(CoffeeKnowledgeCatalog.brewRecipes) { recipe in
                        let selected = recipe.id == selectedRecipe.id
                        Button {
                            SoundManager.shared.playTap()
                            HapticsManager.shared.selection()
                            selectRecipe(recipe)
                        } label: {
                            Text(recipe.name)
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundColor(selected ? .white : AppTheme.textPrimary)
                                .padding(.horizontal, 13)
                                .padding(.vertical, 9)
                                .background(selected ? AppTheme.espresso : Color.white)
                                .clipShape(Capsule())
                                .overlay(
                                    Capsule().stroke(selected ? AppTheme.espresso : AppTheme.border, lineWidth: 1.2)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            // Dose & Auto-Scaled Ratio Card
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(selectedRecipe.name)
                            .font(.system(size: 17, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                        Text(selectedRecipe.subtitle)
                            .font(.system(size: 12.5, weight: .medium, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                    }
                    Spacer()
                    CoffeePill(text: "\(selectedRecipe.waterTempC)°C", tint: AppTheme.berry, icon: "thermometer.medium")
                }

                // Auto-calculated Dose : Water readout
                HStack(spacing: 10) {
                    brewWeightTile(label: "COFFEE DOSE", value: "\(Int(coffeeDoseGrams.rounded()))g", tint: AppTheme.espresso)
                    brewWeightTile(label: selectedRecipe.method == .espresso ? "TARGET YIELD" : "TOTAL WATER", value: "\(totalTargetWaterGrams)g", tint: AppTheme.slate)
                    brewWeightTile(label: "RATIO", value: "1:\(Int(selectedRecipe.ratio.rounded()))", tint: AppTheme.cremaDeep)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("Scale Recipe Dose: \(Int(coffeeDoseGrams.rounded()))g")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                    Slider(
                        value: $coffeeDoseGrams,
                        in: selectedRecipe.minDoseGrams...selectedRecipe.maxDoseGrams,
                        step: 1
                    )
                    .tint(AppTheme.cremaDeep)
                    .disabled(isTimerRunning)
                }

                Text("Grind: \(selectedRecipe.grindLabel)")
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)
            }
            .cafeCard(padding: 15, cornerRadius: 20)

            // Live Circular Brew Timer Console
            VStack(spacing: 16) {
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.14), lineWidth: 12)
                        .frame(width: 174, height: 174)

                    Circle()
                        .trim(from: 0, to: timerProgress)
                        .stroke(
                            LinearGradient(
                                colors: [AppTheme.crema, AppTheme.honey, AppTheme.sage],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            style: StrokeStyle(lineWidth: 12, lineCap: .round)
                        )
                        .frame(width: 174, height: 174)
                        .rotationEffect(.degrees(-90))
                        .animation(.linear(duration: 0.3), value: timerProgress)

                    VStack(spacing: 4) {
                        Text(formatClock(elapsedSeconds))
                            .font(.system(size: 38, weight: .heavy, design: .monospaced))
                            .foregroundColor(.white)
                        Text("of \(formatClock(selectedRecipe.totalSeconds))")
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .foregroundColor(Color.white.opacity(0.68))
                        let targetGrams = Int((Double(totalTargetWaterGrams) * currentTimerStep.cumulativeWaterFraction).rounded())
                        Text("Pour to \(targetGrams)g")
                            .font(.system(size: 12, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.honey)
                            .padding(.top, 2)
                    }
                }

                // Active step callout
                VStack(spacing: 5) {
                    Text(brewCompletedBanner ? "BREW COMPLETE! (+25 XP)" : currentTimerStep.title.uppercased())
                        .font(.system(size: 12, weight: .heavy, design: .rounded))
                        .foregroundColor(brewCompletedBanner ? Color(hex: 0x7ED4A2) : AppTheme.honey)
                    Text(brewCompletedBanner ? "Swirl gently, let cool 2 minutes so sweetness blossoms, and log tasting notes in the Tasting tab!" : currentTimerStep.instruction)
                        .font(.system(size: 13.5, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.92))
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal, 6)

                HStack(spacing: 12) {
                    Button {
                        toggleBrewTimer()
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: isTimerRunning ? "pause.fill" : "play.fill")
                            Text(isTimerRunning ? "Pause" : (elapsedSeconds > 0 ? "Resume" : "Start Brew"))
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(TactileButtonStyle(fill: AppTheme.crema, shadow: AppTheme.cremaDeep))

                    Button {
                        resetBrewTimer()
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                            .frame(width: 24)
                    }
                    .buttonStyle(TactileButtonStyle(fill: AppTheme.darkConsoleCard, shadow: Color.black))
                }
            }
            .padding(20)
            .background(AppTheme.darkConsole)
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))

            // Full Pour Schedule Checklist
            VStack(alignment: .leading, spacing: 10) {
                Text("STEP-BY-STEP POUR SCHEDULE")
                    .font(.system(size: 11, weight: .heavy, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)

                ForEach(Array(selectedRecipe.steps.enumerated()), id: \.element.id) { idx, step in
                    let isActive = isTimerRunning && currentTimerStep.id == step.id
                    let isDone = elapsedSeconds >= step.endSecond
                    let stepGrams = Int((Double(totalTargetWaterGrams) * step.cumulativeWaterFraction).rounded())

                    HStack(alignment: .top, spacing: 10) {
                        ZStack {
                            Circle()
                                .fill(isDone ? AppTheme.sage : (isActive ? AppTheme.cremaDeep : AppTheme.subtleSurface))
                                .frame(width: 28, height: 28)
                            Text(isDone ? "✓" : "\(idx + 1)")
                                .font(.system(size: 12, weight: .heavy, design: .rounded))
                                .foregroundColor(isDone || isActive ? .white : AppTheme.textSecondary)
                        }

                        VStack(alignment: .leading, spacing: 3) {
                            HStack {
                                Text(step.title)
                                    .font(.system(size: 14, weight: .bold, design: .rounded))
                                    .foregroundColor(AppTheme.textPrimary)
                                Spacer()
                                Text("\(formatClock(step.startSecond))–\(formatClock(step.endSecond)) · \(stepGrams)g")
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                                    .foregroundColor(isActive ? AppTheme.cremaDeep : AppTheme.textMuted)
                            }
                            Text(step.instruction)
                                .font(.system(size: 12.5, weight: .medium, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    .padding(11)
                    .background(isActive ? AppTheme.crema.opacity(0.11) : AppTheme.canvas)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(isActive ? AppTheme.cremaDeep : Color.clear, lineWidth: 1.4)
                    )
                }
            }
            .cafeCard(padding: 15, cornerRadius: 20)
        }
    }

    private func brewWeightTile(label: String, value: String, tint: Color) -> some View {
        VStack(spacing: 3) {
            Text(value)
                .font(.system(size: 19, weight: .heavy, design: .monospaced))
                .foregroundColor(tint)
            Text(label)
                .font(.system(size: 9.5, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textMuted)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(AppTheme.canvas)
        .clipShape(RoundedRectangle(cornerRadius: 13, style: .continuous))
    }

    private func selectRecipe(_ recipe: BrewRecipeTemplate) {
        isTimerRunning = false
        elapsedSeconds = 0
        lastAnnouncedStepId = ""
        brewCompletedBanner = false
        selectedRecipe = recipe
        coffeeDoseGrams = recipe.defaultDoseGrams
    }

    private func toggleBrewTimer() {
        SoundManager.shared.playTap()
        HapticsManager.shared.impact()
        if elapsedSeconds >= selectedRecipe.totalSeconds {
            elapsedSeconds = 0
            brewCompletedBanner = false
            lastAnnouncedStepId = ""
        }
        isTimerRunning.toggle()
        if isTimerRunning && lastAnnouncedStepId.isEmpty {
            lastAnnouncedStepId = currentTimerStep.id
        }
    }

    private func resetBrewTimer() {
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        isTimerRunning = false
        elapsedSeconds = 0
        lastAnnouncedStepId = ""
        brewCompletedBanner = false
    }

    private func tickBrewTimer() {
        elapsedSeconds += 1
        let stepNow = currentTimerStep
        if stepNow.id != lastAnnouncedStepId {
            lastAnnouncedStepId = stepNow.id
            SoundManager.shared.playTimerStep()
            HapticsManager.shared.impact()
        }
        if elapsedSeconds >= selectedRecipe.totalSeconds {
            isTimerRunning = false
            brewCompletedBanner = true
            store.recordGuidedBrewCompleted()
            SoundManager.shared.playVictory()
            HapticsManager.shared.success()
        }
    }

    private func formatClock(_ total: Int) -> String {
        String(format: "%d:%02d", total / 60, total % 60)
    }
}
