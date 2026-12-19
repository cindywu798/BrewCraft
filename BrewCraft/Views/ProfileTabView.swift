import SwiftUI

/// Barista Profile, Rank progression, Practice Drills, Unlockable Badges, and Preferences.
struct ProfileTabView: View {
    @EnvironmentObject private var store: AppStore
    let onStartSession: (QuizSessionMode) -> Void

    @State private var showResetAlert: Bool = false

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.canvas.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        rankHeaderCard
                        statsGrid
                        practiceDrillsCard
                        badgesCard
                        settingsCard
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                    .frame(maxWidth: 680)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle("Barista Profile")
            .navigationBarTitleDisplayMode(.large)
            .alert("Reset All BrewCraft Progress?", isPresented: $showResetAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) {
                    store.resetAllProgress()
                }
            } message: {
                Text("This clears your completed lessons, XP, streaks, dial-in challenges, and restores sample tasting notes.")
            }
        }
    }

    // MARK: - Rank Card

    private var rankHeaderCard: some View {
        let rank = store.currentRank
        let nextXP = rank.nextXP ?? rank.minXP
        let progress: Double = {
            guard let target = rank.nextXP else { return 1.0 }
            let span = max(target - rank.minXP, 1)
            return min(max(Double(store.profile.totalXP - rank.minXP) / Double(span), 0.04), 1.0)
        }()

        return VStack(spacing: 14) {
            HStack(spacing: 14) {
                BeanMascotView(mood: .proud, size: 74)

                VStack(alignment: .leading, spacing: 4) {
                    CoffeePill(text: rank.title, tint: AppTheme.cremaDeep, icon: rank.badgeSymbol)
                    Text(store.displayName)
                        .font(.system(size: 21, weight: .heavy, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Text("\(store.profile.totalXP) Total XP · \(store.profile.totalStars) Stars Earned")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                }
                Spacer()
            }

            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    Text(rank.nextXP == nil ? "Highest Barista Rank Reached!" : "Next Rank Progress")
                        .font(.system(size: 11.5, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                    Spacer()
                    if rank.nextXP != nil {
                        Text("\(store.profile.totalXP) / \(nextXP) XP")
                            .font(.system(size: 11.5, weight: .heavy, design: .monospaced))
                            .foregroundColor(AppTheme.cremaDeep)
                    }
                }
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(AppTheme.subtleSurface)
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [AppTheme.espresso, AppTheme.crema],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: max(10, geo.size.width * progress))
                    }
                }
                .frame(height: 10)
            }
        }
        .cafeCard(padding: 16, cornerRadius: 22)
    }

    // MARK: - 4 Stat Tiles

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
            statTile(title: "Day Streak", value: "\(store.profile.streakDays)", icon: "flame.fill", tint: AppTheme.berry)
            statTile(title: "Quiz Accuracy", value: "\(store.profile.accuracyPercent)%", icon: "checkmark.seal.fill", tint: AppTheme.sage)
            statTile(title: "Lessons Done", value: "\(store.profile.completedLessonCount)/\(CurriculumCatalog.allLessons.count)", icon: "book.fill", tint: AppTheme.cremaDeep)
            statTile(title: "Cups Logged", value: "\(store.tastingEntries.count)", icon: "cup.and.saucer.fill", tint: AppTheme.slate)
        }
    }

    private func statTile(title: String, value: String, icon: String, tint: Color) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(tint)
                .frame(width: 38, height: 38)
                .background(tint.opacity(0.13))
                .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(value)
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundColor(AppTheme.textPrimary)
                Text(title)
                    .font(.system(size: 11.5, weight: .semibold, design: .rounded))
                    .foregroundColor(AppTheme.textSecondary)
            }
            Spacer(minLength: 0)
        }
        .cafeCard(padding: 12, cornerRadius: 16)
    }

    // MARK: - Practice Drills

    private var practiceDrillsCard: some View {
        VStack(alignment: .leading, spacing: 11) {
            SectionKicker(kicker: "SHARPEN YOUR PALATE", title: "Quick Barista Drills")

            drillRow(
                title: "5-Question Espresso Sprint",
                subtitle: "Randomized check across origins, roasting, extraction & milk.",
                icon: "bolt.fill",
                tint: AppTheme.cremaDeep,
                action: { onStartSession(.espressoSprint) }
            )

            drillRow(
                title: "Barista Blind Dial-In & Myths",
                subtitle: "Real café troubleshooting scenarios and myth-busters.",
                icon: "wand.and.stars",
                tint: AppTheme.sage,
                action: { onStartSession(.randomCuppingQuiz) }
            )

            drillRow(
                title: "Mistake Refresher (\(store.profile.mistakeQuestionIds.count) queued)",
                subtitle: store.profile.mistakeQuestionIds.isEmpty
                    ? "Zero missed questions queued—tap for a fresh refresher!"
                    : "Revisit questions you missed to clear your queue.",
                icon: "arrow.triangle.2.circlepath",
                tint: AppTheme.berry,
                action: { onStartSession(.mistakeReview) }
            )
        }
        .cafeCard(padding: 16, cornerRadius: 20)
    }

    private func drillRow(title: String, subtitle: String, icon: String, tint: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 36, height: 36)
                    .background(tint)
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 14.5, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.textPrimary)
                    Text(subtitle)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(AppTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(AppTheme.textMuted)
            }
            .padding(11)
            .background(AppTheme.canvas)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
    }

    // MARK: - Unlockable Badges

    private var badgesCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            let unlockedCount = AppStore.allBadges.filter { store.isBadgeUnlocked($0.id) }.count
            SectionKicker(kicker: "ACHIEVEMENTS (\(unlockedCount)/\(AppStore.allBadges.count))", title: "Roastery Badges")

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(AppStore.allBadges) { badge in
                    let unlocked = store.isBadgeUnlocked(badge.id)
                    let tint = Color(hex: badge.accentHex)
                    VStack(spacing: 6) {
                        Image(systemName: badge.symbolName)
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(unlocked ? .white : AppTheme.textMuted)
                            .frame(width: 46, height: 46)
                            .background(unlocked ? tint : AppTheme.subtleSurface)
                            .clipShape(Circle())
                        Text(badge.title)
                            .font(.system(size: 13, weight: .heavy, design: .rounded))
                            .foregroundColor(unlocked ? AppTheme.textPrimary : AppTheme.textMuted)
                            .multilineTextAlignment(.center)
                        Text(badge.subtitle)
                            .font(.system(size: 11, weight: .medium, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                            .multilineTextAlignment(.center)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(11)
                    .frame(maxWidth: .infinity, minHeight: 122)
                    .background(unlocked ? tint.opacity(0.08) : AppTheme.canvas)
                    .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15, style: .continuous)
                            .stroke(unlocked ? tint.opacity(0.4) : AppTheme.border, lineWidth: 1.1)
                    )
                    .opacity(unlocked ? 1.0 : 0.72)
                }
            }
        }
        .cafeCard(padding: 16, cornerRadius: 20)
    }

    // MARK: - Preferences

    private var settingsCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionKicker(kicker: "PREFERENCES", title: "App Settings")

            Toggle(isOn: $store.soundEnabled) {
                Label("Café Sound Effects", systemImage: "speaker.wave.2.fill")
                    .font(.system(size: 14.5, weight: .semibold, design: .rounded))
            }
            .tint(AppTheme.sage)

            Toggle(isOn: $store.hapticsEnabled) {
                Label("Tactile Haptics", systemImage: "hand.tap.fill")
                    .font(.system(size: 14.5, weight: .semibold, design: .rounded))
            }
            .tint(AppTheme.sage)

            HStack {
                Label("Daily XP Goal", systemImage: "target")
                    .font(.system(size: 14.5, weight: .semibold, design: .rounded))
                Spacer()
                Picker("Daily Goal", selection: $store.profile.dailyXPGoal) {
                    Text("40 XP").tag(40)
                    Text("60 XP").tag(60)
                    Text("100 XP").tag(100)
                    Text("150 XP").tag(150)
                }
                .pickerStyle(.menu)
                .tint(AppTheme.cremaDeep)
            }

            Divider()

            Button(role: .destructive) {
                showResetAlert = true
            } label: {
                HStack {
                    Image(systemName: "arrow.counterclockwise")
                    Text("Reset Learning Progress")
                }
                .font(.system(size: 14, weight: .bold, design: .rounded))
            }
        }
        .cafeCard(padding: 16, cornerRadius: 20)
    }
}
