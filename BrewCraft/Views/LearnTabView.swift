import SwiftUI

/// Primary curriculum map presenting the 8-unit Specialty Coffee Mastery path and quick drills.
struct LearnTabView: View {
    @EnvironmentObject private var store: AppStore
    let onStartSession: (QuizSessionMode) -> Void
    let onOpenBrewLab: (BrewMethod) -> Void

    @State private var expandedUnitIds: Set<String> = ["u1", "u2"]

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.canvas.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        heroHeaderCard
                        quickActionsRow

                        if !store.profile.mistakeQuestionIds.isEmpty {
                            mistakeReviewBanner
                        }

                        VStack(alignment: .leading, spacing: 14) {
                            SectionKicker(
                                kicker: "SPECIALTY COFFEE ACADEMY",
                                title: "8 Units · 24 Interactive Lessons"
                            )

                            ForEach(CurriculumCatalog.allUnits) { unit in
                                unitCard(unit)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                    .frame(maxWidth: 680)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle("BrewCraft")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    // MARK: - Hero Card

    private var heroHeaderCard: some View {
        let totalLessons = CurriculumCatalog.allLessons.count
        let doneCount = store.profile.completedLessonCount
        let dailyGoal = max(store.profile.dailyXPGoal, 1)
        let dailyFrac = min(Double(store.profile.todayXP) / Double(dailyGoal), 1.0)
        let nextLesson = CurriculumCatalog.allLessons.first { !store.progress(for: $0.id).completed }
            ?? CurriculumCatalog.allLessons.first

        return VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 14) {
                BeanMascotView(mood: doneCount > 0 ? .proud : .happy, size: 70)

                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        CoffeePill(text: store.currentRank.title, tint: AppTheme.cremaDeep, icon: store.currentRank.badgeSymbol)
                        CoffeePill(text: "\(store.profile.streakDays)d streak", tint: AppTheme.berry, icon: "flame.fill")
                    }
                    Text("Good brew, \(store.displayName)")
                        .font(.system(size: 19, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Text("\(doneCount) of \(totalLessons) lessons mastered · \(store.profile.totalXP) XP")
                        .font(.system(size: 12.5, weight: .semibold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                }
                Spacer(minLength: 0)
            }

            // Daily XP progress bar
            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    Text("Daily Tasting Goal")
                        .font(.system(size: 11.5, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                    Spacer()
                    Text("\(store.profile.todayXP) / \(dailyGoal) XP")
                        .font(.system(size: 11.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(AppTheme.sageDeep)
                }
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(AppTheme.subtleSurface)
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [AppTheme.crema, AppTheme.sage],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: max(8, geo.size.width * dailyFrac))
                    }
                }
                .frame(height: 9)
            }

            if let next = nextLesson {
                Button {
                    onStartSession(.lesson(next))
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(doneCount == 0 ? "START FIRST LESSON" : "CONTINUE LEARNING")
                                .font(.system(size: 10, weight: .heavy, design: .rounded))
                                .opacity(0.85)
                            Text(next.title)
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                        }
                        Spacer()
                        Image(systemName: "play.circle.fill")
                            .font(.system(size: 24))
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(TactileButtonStyle(fill: AppTheme.espresso, shadow: AppTheme.espressoDeep))
            }
        }
        .cafeCard(padding: 16, cornerRadius: 22)
    }

    // MARK: - Quick Actions Row

    private var quickActionsRow: some View {
        HStack(spacing: 10) {
            Button {
                onStartSession(.espressoSprint)
            } label: {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Image(systemName: "bolt.fill")
                            .foregroundColor(AppTheme.cremaDeep)
                        Spacer()
                        Text("5 Qs")
                            .font(.system(size: 10.5, weight: .heavy, design: .monospaced))
                            .foregroundColor(AppTheme.cremaDeep)
                    }
                    Text("Espresso Sprint")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Text("Fast mixed coffee quiz")
                        .font(.system(size: 11.5, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .cafeCard(padding: 13, cornerRadius: 16)
            }
            .buttonStyle(.plain)

            Button {
                onOpenBrewLab(.v60)
            } label: {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Image(systemName: "slider.horizontal.3")
                            .foregroundColor(AppTheme.sage)
                        Spacer()
                        Text("LAB")
                            .font(.system(size: 10.5, weight: .heavy, design: .monospaced))
                            .foregroundColor(AppTheme.sage)
                    }
                    Text("Dial-In Simulator")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Text("EY, TDS & Brew Timer")
                        .font(.system(size: 11.5, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .cafeCard(padding: 13, cornerRadius: 16)
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: - Mistake Review Callout

    private var mistakeReviewBanner: some View {
        Button {
            onStartSession(.mistakeReview)
        } label: {
            HStack(spacing: 12) {
                Image(systemName: "arrow.triangle.2.circlepath.circle.fill")
                    .font(.system(size: 28))
                    .foregroundColor(AppTheme.berry)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Review \(store.profile.mistakeQuestionIds.count) Missed Question\(store.profile.mistakeQuestionIds.count == 1 ? "" : "s")")
                        .font(.system(size: 14.5, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Text("Turn tricky extraction & tasting topics into strength")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(AppTheme.berry)
            }
            .padding(14)
            .background(AppTheme.berry.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(AppTheme.berry.opacity(0.28), lineWidth: 1.2)
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Unit Accordion Card

    private func unitCard(_ unit: CoffeeUnit) -> some View {
        let tint = Color(hex: unit.accentHex)
        let doneInUnit = store.completedCount(in: unit)
        let isExpanded = expandedUnitIds.contains(unit.id)

        return VStack(spacing: 0) {
            Button {
                SoundManager.shared.playTap()
                HapticsManager.shared.tap()
                withAnimation(.spring(response: 0.3, dampingFraction: 0.82)) {
                    if isExpanded {
                        expandedUnitIds.remove(unit.id)
                    } else {
                        expandedUnitIds.insert(unit.id)
                    }
                }
            } label: {
                HStack(spacing: 12) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(tint.opacity(0.14))
                            .frame(width: 46, height: 46)
                        Image(systemName: unit.iconName)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(tint)
                    }

                    VStack(alignment: .leading, spacing: 3) {
                        HStack(spacing: 6) {
                            Text("UNIT \(unit.number)")
                                .font(.system(size: 10.5, weight: .heavy, design: .rounded))
                                .foregroundColor(tint)
                            Text("· \(doneInUnit)/\(unit.lessons.count) done")
                                .font(.system(size: 10.5, weight: .bold, design: .rounded))
                                .foregroundColor(AppTheme.textMuted)
                        }
                        Text(unit.title)
                            .font(.system(size: 16.5, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                        Text(unit.subtitle)
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    Spacer(minLength: 4)

                    Image(systemName: isExpanded ? "chevron.up.circle.fill" : "chevron.down.circle")
                        .font(.system(size: 20))
                        .foregroundColor(isExpanded ? tint : AppTheme.textMuted)
                }
                .padding(14)
            }
            .buttonStyle(.plain)

            if isExpanded {
                Divider().background(AppTheme.border)

                VStack(spacing: 10) {
                    ForEach(unit.lessons) { lesson in
                        lessonRow(lesson, accent: tint)
                    }
                }
                .padding(12)
                .background(AppTheme.canvas.opacity(0.65))
            }
        }
        .background(AppTheme.card)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(isExpanded ? tint.opacity(0.45) : AppTheme.border, lineWidth: 1.3)
        )
        .shadow(color: AppTheme.espresso.opacity(0.04), radius: 8, y: 3)
    }

    private func lessonRow(_ lesson: CoffeeLesson, accent: Color) -> some View {
        let lp = store.progress(for: lesson.id)

        return Button {
            onStartSession(.lesson(lesson))
        } label: {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(lp.completed ? accent : AppTheme.subtleSurface)
                        .frame(width: 40, height: 40)
                    Image(systemName: lp.completed ? "checkmark" : lesson.iconName)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(lp.completed ? .white : accent)
                }

                VStack(alignment: .leading, spacing: 3) {
                    Text(lesson.title)
                        .font(.system(size: 14.5, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                        .multilineTextAlignment(.leading)
                    Text(lesson.subtitle)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)

                    HStack(spacing: 8) {
                        Label("\(lesson.estimatedMinutes) min", systemImage: "clock")
                        Label("+\(lesson.xpReward) XP", systemImage: "star.fill")
                        if lesson.briefing.diagram != nil {
                            Label("Diagram", systemImage: "chart.bar.doc.horizontal")
                        }
                    }
                    .font(.system(size: 10.5, weight: .bold, design: .rounded))
                    .foregroundColor(AppTheme.textMuted)
                }

                Spacer(minLength: 4)

                VStack(alignment: .trailing, spacing: 4) {
                    if lp.completed {
                        HStack(spacing: 2) {
                            ForEach(1...3, id: \.self) { starIdx in
                                Image(systemName: starIdx <= lp.stars ? "star.fill" : "star")
                                    .font(.system(size: 11))
                                    .foregroundColor(starIdx <= lp.stars ? AppTheme.honey : AppTheme.border)
                            }
                        }
                    } else {
                        Text("Start")
                            .font(.system(size: 11.5, weight: .bold, design: .rounded))
                            .foregroundColor(accent)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(accent.opacity(0.12))
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(12)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 15, style: .continuous)
                    .stroke(lp.completed ? accent.opacity(0.35) : AppTheme.border, lineWidth: 1.1)
            )
        }
        .buttonStyle(.plain)
    }
}
