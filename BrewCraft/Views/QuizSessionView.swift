import SwiftUI

/// Full-screen interactive lesson briefing + multi-format coffee quiz session.
struct QuizSessionView: View {
    @Environment(\.dismiss) private var dismiss
    private let store: AppStore
    @StateObject private var vm: QuizSessionViewModel
    let onOpenBrewLab: (BrewMethod) -> Void

    @MainActor
    init(
        mode: QuizSessionMode,
        store: AppStore,
        onOpenBrewLab: @escaping (BrewMethod) -> Void
    ) {
        self.store = store
        self.onOpenBrewLab = onOpenBrewLab
        _vm = StateObject(wrappedValue: QuizSessionViewModel(mode: mode, store: store))
    }

    var body: some View {
        ZStack {
            AppTheme.canvas.ignoresSafeArea()

            VStack(spacing: 0) {
                topBar

                switch vm.phase {
                case .briefing:
                    if let lesson = vm.lesson {
                        briefingView(lesson)
                    }
                case .question:
                    if let question = vm.currentQuestion {
                        questionView(question)
                    }
                case .summary:
                    summaryView
                }
            }
        }
    }

    // MARK: - Top Navigation & Progress Bar

    private var topBar: some View {
        HStack(spacing: 12) {
            Button {
                SoundManager.shared.playTap()
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(AppTheme.textSecondary)
                    .frame(width: 34, height: 34)
                    .background(AppTheme.subtleSurface)
                    .clipShape(Circle())
            }

            if vm.phase == .question {
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(AppTheme.subtleSurface)
                        Capsule()
                            .fill(AppTheme.sage)
                            .frame(width: max(8, geo.size.width * vm.progressFraction))
                            .animation(.spring(response: 0.35, dampingFraction: 0.8), value: vm.progressFraction)
                    }
                }
                .frame(height: 10)

                Text("\(vm.currentIndex + 1)/\(vm.questions.count)")
                    .font(.system(size: 12, weight: .heavy, design: .monospaced))
                    .foregroundColor(AppTheme.textSecondary)
            } else {
                Text(vm.mode.title)
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                    .lineLimit(1)
                Spacer()
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(AppTheme.canvas)
    }

    // MARK: - Phase 1: Concept Briefing

    private func briefingView(_ lesson: CoffeeLesson) -> some View {
        let b = lesson.briefing

        return VStack(spacing: 0) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 16) {
                    HStack(spacing: 12) {
                        BeanMascotView(mood: .brewing, size: 62)
                        VStack(alignment: .leading, spacing: 4) {
                            CoffeePill(text: "CONCEPT BRIEFING", tint: AppTheme.cremaDeep, icon: "book.fill")
                            Text(b.headline)
                                .font(.system(size: 20, weight: .heavy, design: .rounded))
                                .foregroundColor(AppTheme.textPrimary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }

                    Text(b.summary)
                        .font(.system(size: 15, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary.opacity(0.9))
                        .lineSpacing(4)
                        .cafeCard(padding: 16, cornerRadius: 18)

                    if let diagram = b.diagram {
                        CoffeeDiagramCard(kind: diagram)
                    }

                    // Key takeaways
                    VStack(alignment: .leading, spacing: 10) {
                        Text("KEY TAKEAWAYS")
                            .font(.system(size: 11, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.sageDeep)

                        ForEach(Array(b.keyTakeaways.enumerated()), id: \.offset) { idx, point in
                            HStack(alignment: .top, spacing: 10) {
                                Text("\(idx + 1)")
                                    .font(.system(size: 11, weight: .heavy, design: .rounded))
                                    .foregroundColor(.white)
                                    .frame(width: 22, height: 22)
                                    .background(AppTheme.sage)
                                    .clipShape(Circle())
                                Text(point)
                                    .font(.system(size: 13.5, weight: .medium, design: .rounded))
                                    .foregroundColor(AppTheme.textPrimary)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                    .cafeCard(padding: 15, cornerRadius: 18)

                    // Barista Pro Tip
                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "lightbulb.fill")
                            .font(.system(size: 18))
                            .foregroundColor(AppTheme.honey)
                            .padding(.top, 2)
                        VStack(alignment: .leading, spacing: 3) {
                            Text("BARISTA PRO TIP")
                                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                                .foregroundColor(AppTheme.cremaDeep)
                            Text(b.baristaTip)
                                .font(.system(size: 13.5, weight: .medium, design: .rounded))
                                .foregroundColor(AppTheme.textPrimary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    .padding(14)
                    .background(AppTheme.honey.opacity(0.11))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(AppTheme.honey.opacity(0.32), lineWidth: 1.2)
                    )

                    // In-the-Cup Example
                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "cup.and.saucer.fill")
                            .font(.system(size: 16))
                            .foregroundColor(AppTheme.espresso)
                            .padding(.top, 2)
                        VStack(alignment: .leading, spacing: 3) {
                            Text("IN THE CUP")
                                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                                .foregroundColor(AppTheme.espresso)
                            Text(b.tastingExample)
                                .font(.system(size: 13, weight: .medium, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    .padding(13)
                    .background(AppTheme.subtleSurface)
                    .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
                }
                .padding(.horizontal, 18)
                .padding(.top, 6)
                .padding(.bottom, 24)
                .frame(maxWidth: 640)
                .frame(maxWidth: .infinity)
            }

            VStack(spacing: 8) {
                Button {
                    vm.startQuestionsFromBriefing()
                } label: {
                    HStack(spacing: 8) {
                        Text("Start \(lesson.questions.count)-Question Check")
                        Image(systemName: "arrow.right.circle.fill")
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(TactileButtonStyle(fill: AppTheme.espresso, shadow: AppTheme.espressoDeep))
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .background(AppTheme.canvas)
        }
    }

    // MARK: - Phase 2: Interactive Question

    private func questionView(_ q: CoffeeQuestion) -> some View {
        VStack(spacing: 0) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        CoffeePill(text: q.kind.badgeLabel, tint: kindAccent(q.kind), icon: q.kind.symbolName)
                        Spacer()
                        if vm.comboStreak >= 2 {
                            CoffeePill(text: "\(vm.comboStreak)× Combo", tint: AppTheme.honey, icon: "flame.fill")
                        }
                    }

                    if let banner = q.scenarioBanner {
                        HStack(spacing: 8) {
                            Image(systemName: "waveform.path.ecg")
                                .foregroundColor(AppTheme.crema)
                            Text(banner)
                                .font(.system(size: 12.5, weight: .bold, design: .monospaced))
                                .foregroundColor(.white)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(AppTheme.darkConsole)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }

                    Text(q.prompt)
                        .font(.system(size: 19, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)

                    if q.kind == .sequenceOrder {
                        sequenceOrderBody(q)
                    } else {
                        multipleChoiceBody(q)
                    }

                    // Hint toggle
                    if !vm.hasSubmitted {
                        Button {
                            SoundManager.shared.playTap()
                            withAnimation { vm.showHint.toggle() }
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "lightbulb")
                                Text(vm.showHint ? "Hide Barista Hint" : "Need a Barista Hint?")
                            }
                            .font(.system(size: 12.5, weight: .bold, design: .rounded))
                            .foregroundColor(AppTheme.cremaDeep)
                        }
                        .padding(.top, 2)

                        if vm.showHint {
                            Text(q.hint)
                                .font(.system(size: 13, weight: .medium, design: .rounded))
                                .foregroundColor(AppTheme.textSecondary)
                                .padding(12)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(AppTheme.honey.opacity(0.11))
                                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                    }

                    // Post-submit explanation card
                    if vm.hasSubmitted {
                        explanationCard(q)
                    }
                }
                .padding(.horizontal, 18)
                .padding(.top, 6)
                .padding(.bottom, 24)
                .frame(maxWidth: 640)
                .frame(maxWidth: .infinity)
            }

            // Bottom action CTA
            VStack {
                if !vm.hasSubmitted {
                    Button {
                        vm.submitAnswer()
                    } label: {
                        Text("Check Answer")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(
                        TactileButtonStyle(
                            fill: vm.canSubmit ? AppTheme.espresso : AppTheme.border,
                            shadow: vm.canSubmit ? AppTheme.espressoDeep : AppTheme.textMuted.opacity(0.4),
                            foreground: vm.canSubmit ? .white : AppTheme.textMuted
                        )
                    )
                    .disabled(!vm.canSubmit)
                } else {
                    Button {
                        vm.advance(store: store)
                    } label: {
                        HStack(spacing: 8) {
                            Text(vm.currentIndex + 1 < vm.questions.count ? "Continue" : "See Results")
                            Image(systemName: "arrow.right")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(
                        TactileButtonStyle(
                            fill: vm.isCurrentCorrect ? AppTheme.sage : AppTheme.cremaDeep,
                            shadow: vm.isCurrentCorrect ? AppTheme.sageDeep : AppTheme.espressoDeep
                        )
                    )
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .background(AppTheme.canvas)
        }
    }

    private func multipleChoiceBody(_ q: CoffeeQuestion) -> some View {
        let letters = ["A", "B", "C", "D"]
        return VStack(spacing: 10) {
            ForEach(Array(q.choices.enumerated()), id: \.offset) { idx, choice in
                let isSelected = vm.selectedChoiceIndex == idx
                let isCorrectChoice = idx == q.correctIndex

                let borderColor: Color = {
                    if vm.hasSubmitted {
                        if isCorrectChoice { return AppTheme.sage }
                        if isSelected && !isCorrectChoice { return AppTheme.berry }
                        return AppTheme.border
                    }
                    return isSelected ? AppTheme.cremaDeep : AppTheme.border
                }()

                let bgColor: Color = {
                    if vm.hasSubmitted {
                        if isCorrectChoice { return AppTheme.sage.opacity(0.11) }
                        if isSelected && !isCorrectChoice { return AppTheme.berry.opacity(0.09) }
                        return Color.white
                    }
                    return isSelected ? AppTheme.crema.opacity(0.10) : Color.white
                }()

                Button {
                    vm.selectChoice(idx)
                } label: {
                    HStack(alignment: .top, spacing: 12) {
                        Text(idx < letters.count ? letters[idx] : "\(idx + 1)")
                            .font(.system(size: 12.5, weight: .heavy, design: .rounded))
                            .foregroundColor(isSelected || (vm.hasSubmitted && isCorrectChoice) ? .white : AppTheme.textSecondary)
                            .frame(width: 28, height: 28)
                            .background(
                                vm.hasSubmitted && isCorrectChoice
                                    ? AppTheme.sage
                                    : (vm.hasSubmitted && isSelected ? AppTheme.berry : (isSelected ? AppTheme.cremaDeep : AppTheme.subtleSurface))
                            )
                            .clipShape(Circle())

                        Text(choice)
                            .font(.system(size: 14.5, weight: .semibold, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)

                        Spacer(minLength: 4)

                        if vm.hasSubmitted && isCorrectChoice {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(AppTheme.sage)
                        } else if vm.hasSubmitted && isSelected && !isCorrectChoice {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(AppTheme.berry)
                        }
                    }
                    .padding(14)
                    .background(bgColor)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(borderColor, lineWidth: isSelected || (vm.hasSubmitted && isCorrectChoice) ? 2 : 1.2)
                    )
                }
                .buttonStyle(.plain)
                .disabled(vm.hasSubmitted)
            }
        }
    }

    private func sequenceOrderBody(_ q: CoffeeQuestion) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("YOUR ORDERED SEQUENCE")
                        .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                    Spacer()
                    if !vm.selectedSequenceTokens.isEmpty && !vm.hasSubmitted {
                        Button("Reset") {
                            vm.clearSequence()
                        }
                        .font(.system(size: 11.5, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.berry)
                    }
                }

                if vm.selectedSequenceTokens.isEmpty {
                    Text("Tap the steps below in order from 1 to \(q.expectedSequence.count)")
                        .font(.system(size: 13, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textMuted)
                        .frame(maxWidth: .infinity, minHeight: 54)
                        .background(AppTheme.subtleSurface.opacity(0.7))
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                } else {
                    VStack(spacing: 8) {
                        ForEach(Array(vm.selectedSequenceTokens.enumerated()), id: \.offset) { idx, token in
                            let matchesExpected = idx < q.expectedSequence.count && q.expectedSequence[idx] == token
                            Button {
                                vm.removeSequenceToken(at: idx)
                            } label: {
                                HStack(spacing: 10) {
                                    Text("\(idx + 1)")
                                        .font(.system(size: 12, weight: .heavy, design: .rounded))
                                        .foregroundColor(.white)
                                        .frame(width: 24, height: 24)
                                        .background(vm.hasSubmitted ? (matchesExpected ? AppTheme.sage : AppTheme.berry) : AppTheme.espresso)
                                        .clipShape(Circle())

                                    Text(token)
                                        .font(.system(size: 14, weight: .bold, design: .rounded))
                                        .foregroundColor(AppTheme.textPrimary)
                                    Spacer()
                                    if !vm.hasSubmitted {
                                        Image(systemName: "minus.circle.fill")
                                            .foregroundColor(AppTheme.textMuted)
                                    }
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 13, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 13, style: .continuous)
                                        .stroke(
                                            vm.hasSubmitted ? (matchesExpected ? AppTheme.sage : AppTheme.berry) : AppTheme.cremaDeep,
                                            lineWidth: 1.5
                                        )
                                )
                            }
                            .buttonStyle(.plain)
                            .disabled(vm.hasSubmitted)
                        }
                    }
                }
            }

            if !vm.availableSequenceTokens.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("TAP TO ADD NEXT STEP")
                        .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                        ForEach(vm.availableSequenceTokens, id: \.self) { token in
                            Button {
                                vm.appendSequenceToken(token)
                            } label: {
                                Text(token)
                                    .font(.system(size: 13.5, weight: .bold, design: .rounded))
                                    .foregroundColor(AppTheme.espresso)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 12)
                                    .frame(maxWidth: .infinity)
                                    .background(Color.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 13, style: .continuous))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 13, style: .continuous)
                                            .stroke(AppTheme.border, lineWidth: 1.4)
                                    )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }

            if vm.hasSubmitted && !vm.isCurrentCorrect {
                VStack(alignment: .leading, spacing: 4) {
                    Text("CORRECT ORDER")
                        .font(.system(size: 10, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.sageDeep)
                    Text(q.expectedSequence.enumerated().map { "\($0.offset + 1). \($0.element)" }.joined(separator: "  →  "))
                        .font(.system(size: 12.5, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.sageDeep)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(11)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(AppTheme.sage.opacity(0.11))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
    }

    private func explanationCard(_ q: CoffeeQuestion) -> some View {
        let accent = vm.isCurrentCorrect ? AppTheme.sage : AppTheme.berry
        return VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                Image(systemName: vm.isCurrentCorrect ? "checkmark.seal.fill" : "info.circle.fill")
                    .font(.system(size: 18))
                    .foregroundColor(accent)
                Text(vm.isCurrentCorrect ? "Spot On!" : "Barista Note")
                    .font(.system(size: 15, weight: .heavy, design: .rounded))
                    .foregroundColor(accent)
            }
            Text(q.explanation)
                .font(.system(size: 13.5, weight: .medium, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(accent.opacity(0.10))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(accent.opacity(0.35), lineWidth: 1.3)
        )
    }

    // MARK: - Phase 3: Victory Summary

    private var summaryView: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 20) {
                BeanMascotView(mood: .celebrating, size: 106)
                    .padding(.top, 16)

                VStack(spacing: 6) {
                    Text(vm.accuracyPercent >= 80 ? "Dialed In!" : "Great Tasting Session!")
                        .font(.system(size: 28, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Text(vm.mode.title)
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                }

                // Earned Stars
                HStack(spacing: 10) {
                    ForEach(1...3, id: \.self) { star in
                        Image(systemName: star <= vm.earnedStars ? "star.fill" : "star")
                            .font(.system(size: 32))
                            .foregroundColor(star <= vm.earnedStars ? AppTheme.honey : AppTheme.border)
                    }
                }

                // Stat tiles
                HStack(spacing: 10) {
                    summaryStat(label: "ACCURACY", value: "\(vm.accuracyPercent)%", tint: AppTheme.sage)
                    summaryStat(label: "XP EARNED", value: "+\(vm.earnedXP)", tint: AppTheme.cremaDeep)
                    summaryStat(label: "BEST COMBO", value: "\(vm.bestCombo)×", tint: AppTheme.honey)
                }

                if let method = vm.lesson?.briefing.labPresetMethod {
                    Button {
                        onOpenBrewLab(method)
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "slider.horizontal.3")
                            Text("Experiment with \(method.shortName) in Brew Lab")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(TactileButtonStyle(fill: AppTheme.sage, shadow: AppTheme.sageDeep))
                }

                Button {
                    SoundManager.shared.playTap()
                    dismiss()
                } label: {
                    Text("Back to Academy")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(TactileButtonStyle(fill: AppTheme.espresso, shadow: AppTheme.espressoDeep))
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 36)
            .frame(maxWidth: 540)
            .frame(maxWidth: .infinity)
        }
    }

    private func summaryStat(label: String, value: String, tint: Color) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 22, weight: .heavy, design: .rounded))
                .foregroundColor(tint)
            Text(label)
                .font(.system(size: 10, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textMuted)
        }
        .frame(maxWidth: .infinity)
        .cafeCard(padding: 14, cornerRadius: 16)
    }

    private func kindAccent(_ kind: QuestionKind) -> Color {
        switch kind {
        case .multipleChoice: return AppTheme.espresso
        case .dialIn: return AppTheme.cremaDeep
        case .mythBuster: return AppTheme.berry
        case .sequenceOrder: return AppTheme.slate
        }
    }
}
