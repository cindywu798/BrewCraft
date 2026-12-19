import Foundation
import SwiftUI

/// Central observable state store persisting learner progress and tasting journal entries in UserDefaults.
@MainActor
final class AppStore: ObservableObject {
    @Published var profile: PlayerProfile {
        didSet { saveProfile() }
    }

    @Published var tastingEntries: [TastingEntry] {
        didSet { saveTastingEntries() }
    }

    /// Deep-link trigger allowing lessons or Reference cards to load a specific brew method into Brew Lab.
    @Published var pendingLabMethod: BrewMethod?

    @Published var soundEnabled: Bool {
        didSet { SoundManager.shared.isMuted = !soundEnabled }
    }

    @Published var hapticsEnabled: Bool {
        didSet { HapticsManager.shared.isEnabled = hapticsEnabled }
    }

    private let profileKey = "BrewCraft.playerProfile.v1"
    private let tastingKey = "BrewCraft.tastingEntries.v1"

    init() {
        self.soundEnabled = !SoundManager.shared.isMuted
        self.hapticsEnabled = HapticsManager.shared.isEnabled

        if let data = UserDefaults.standard.data(forKey: profileKey),
           let decoded = try? JSONDecoder().decode(PlayerProfile.self, from: data) {
            self.profile = decoded
        } else {
            self.profile = PlayerProfile()
        }

        if let data = UserDefaults.standard.data(forKey: tastingKey),
           let decoded = try? JSONDecoder().decode([TastingEntry].self, from: data) {
            self.tastingEntries = decoded
        } else {
            self.tastingEntries = AppStore.starterTastingEntries()
        }

        refreshDailyRollover()
    }

    // MARK: - Onboarding & Profile

    func completeOnboarding(name: String, background: CoffeeBackground) {
        profile.learnerName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        profile.background = background
        profile.hasCompletedOnboarding = true
        touchStudyDate()
    }

    var displayName: String {
        let trimmed = profile.learnerName.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? "Coffee Explorer" : trimmed
    }

    var currentRank: BaristaRank {
        BaristaRank.rank(for: profile.totalXP)
    }

    // MARK: - Curriculum Progress

    func progress(for lessonId: String) -> LessonProgress {
        profile.lessonProgress[lessonId] ?? LessonProgress()
    }

    func completedCount(in unit: CoffeeUnit) -> Int {
        unit.lessons.filter { progress(for: $0.id).completed }.count
    }

    func recordQuizCompletion(
        lessonId: String?,
        correctCount: Int,
        totalCount: Int,
        earnedXP: Int,
        missedIds: [String],
        masteredIds: [String]
    ) {
        refreshDailyRollover()
        touchStudyDate()

        profile.totalXP += earnedXP
        profile.todayXP += earnedXP
        profile.totalQuestionsAnswered += totalCount
        profile.totalQuestionsCorrect += correctCount

        var mistakes = Set(profile.mistakeQuestionIds)
        for id in masteredIds {
            mistakes.remove(id)
        }
        for id in missedIds {
            mistakes.insert(id)
        }
        profile.mistakeQuestionIds = Array(mistakes)

        if let lessonId = lessonId {
            var lp = profile.lessonProgress[lessonId] ?? LessonProgress()
            let accuracy = totalCount > 0 ? Double(correctCount) / Double(totalCount) : 1.0
            lp.completed = true
            lp.attempts += 1
            lp.bestAccuracy = max(lp.bestAccuracy, accuracy)
            let stars: Int
            if accuracy >= 0.99 {
                stars = 3
            } else if accuracy >= 0.70 {
                stars = 2
            } else {
                stars = 1
            }
            lp.stars = max(lp.stars, stars)
            profile.lessonProgress[lessonId] = lp
        }
    }

    func completeDialInChallenge(_ challenge: DialInChallenge) {
        guard !profile.completedChallengeIds.contains(challenge.id) else { return }
        refreshDailyRollover()
        touchStudyDate()
        profile.completedChallengeIds.append(challenge.id)
        profile.totalXP += challenge.xpReward
        profile.todayXP += challenge.xpReward
    }

    func recordGuidedBrewCompleted() {
        refreshDailyRollover()
        touchStudyDate()
        profile.guidedBrewsCompleted += 1
        profile.totalXP += 25
        profile.todayXP += 25
    }

    // MARK: - Tasting Journal

    func addTastingEntry(_ entry: TastingEntry) {
        refreshDailyRollover()
        touchStudyDate()
        tastingEntries.insert(entry, at: 0)
        profile.totalXP += 20
        profile.todayXP += 20
    }

    func deleteTastingEntry(id: UUID) {
        tastingEntries.removeAll { $0.id == id }
    }

    // MARK: - Badges

    static let allBadges: [BadgeDefinition] = [
        BadgeDefinition(id: "first_cup", title: "First Pour", subtitle: "Complete your first coffee lesson", symbolName: "cup.and.saucer.fill", accentHex: 0xC67B38),
        BadgeDefinition(id: "seed_scholar", title: "Origin Scholar", subtitle: "Master 5 lessons across the curriculum", symbolName: "globe.americas.fill", accentHex: 0x3B7A57),
        BadgeDefinition(id: "extraction_pro", title: "Sweet Spot Dial-In", subtitle: "Solve a Brew Lab Dial-In challenge", symbolName: "slider.horizontal.3", accentHex: 0x3D6B82),
        BadgeDefinition(id: "dial_master", title: "Head Technician", subtitle: "Solve 3+ Brew Lab challenges", symbolName: "dial.high.fill", accentHex: 0x4A2C1D),
        BadgeDefinition(id: "timer_ritual", title: "Morning Ritual", subtitle: "Finish a guided Brew Timer session", symbolName: "timer", accentHex: 0xD99B26),
        BadgeDefinition(id: "cupper_journal", title: "Sensory Palate", subtitle: "Log 3+ coffees in Tasting Journal", symbolName: "book.closed.fill", accentHex: 0xB8434A),
        BadgeDefinition(id: "accuracy_ace", title: "Calibrated Palate", subtitle: "Keep 85%+ accuracy over 15+ questions", symbolName: "checkmark.seal.fill", accentHex: 0x2E7D5B),
        BadgeDefinition(id: "q_grader", title: "BrewCraft Master", subtitle: "Reach 1,000+ total XP", symbolName: "crown.fill", accentHex: 0xA86424)
    ]

    func isBadgeUnlocked(_ badgeId: String) -> Bool {
        switch badgeId {
        case "first_cup": return profile.completedLessonCount >= 1
        case "seed_scholar": return profile.completedLessonCount >= 5
        case "extraction_pro": return profile.completedChallengeIds.count >= 1
        case "dial_master": return profile.completedChallengeIds.count >= 3
        case "timer_ritual": return profile.guidedBrewsCompleted >= 1
        case "cupper_journal": return tastingEntries.count >= 3
        case "accuracy_ace": return profile.totalQuestionsAnswered >= 15 && profile.accuracyPercent >= 85
        case "q_grader": return profile.totalXP >= 1000
        default: return false
        }
    }

    func resetAllProgress() {
        let name = profile.learnerName
        let bg = profile.background
        var fresh = PlayerProfile()
        fresh.hasCompletedOnboarding = true
        fresh.learnerName = name
        fresh.background = bg
        profile = fresh
        tastingEntries = AppStore.starterTastingEntries()
    }

    // MARK: - Persistence & Date Helpers

    private static var dayFormatter: DateFormatter {
        let df = DateFormatter()
        df.calendar = Calendar(identifier: .gregorian)
        df.dateFormat = "yyyy-MM-dd"
        return df
    }

    private func todayString() -> String {
        AppStore.dayFormatter.string(from: Date())
    }

    private func refreshDailyRollover() {
        let today = todayString()
        if profile.lastStudyDateString.isEmpty {
            return
        }
        if profile.lastStudyDateString != today {
            profile.todayXP = 0
            if let lastDate = AppStore.dayFormatter.date(from: profile.lastStudyDateString) {
                let days = Calendar.current.dateComponents([.day], from: lastDate, to: Date()).day ?? 0
                if days > 1 {
                    profile.streakDays = 0
                }
            }
        }
    }

    private func touchStudyDate() {
        let today = todayString()
        if profile.lastStudyDateString != today {
            if let lastDate = AppStore.dayFormatter.date(from: profile.lastStudyDateString),
               let days = Calendar.current.dateComponents([.day], from: lastDate, to: Date()).day,
               days == 1 {
                profile.streakDays += 1
            } else if profile.streakDays == 0 {
                profile.streakDays = 1
            }
            profile.lastStudyDateString = today
        }
    }

    private func saveProfile() {
        if let data = try? JSONEncoder().encode(profile) {
            UserDefaults.standard.set(data, forKey: profileKey)
        }
    }

    private func saveTastingEntries() {
        if let data = try? JSONEncoder().encode(tastingEntries) {
            UserDefaults.standard.set(data, forKey: tastingKey)
        }
    }

    private static func starterTastingEntries() -> [TastingEntry] {
        [
            TastingEntry(
                id: UUID(),
                coffeeName: "Yirgacheffe Worka",
                roaster: "Sample Roastery",
                origin: "Ethiopia",
                process: .washed,
                roast: .light,
                brewMethod: .v60,
                flavorTags: ["Jasmine", "Bergamot", "White Peach"],
                aromaScore: 9,
                acidityScore: 9,
                sweetnessScore: 8,
                bodyScore: 7,
                finishScore: 9,
                notes: "Brewed 15g:240g at 94°C (2:55). Tea-like silky mouthfeel with bright Earl Grey aromatics as it cools.",
                date: Date().addingTimeInterval(-86400 * 2)
            ),
            TastingEntry(
                id: UUID(),
                coffeeName: "Huila Pink Bourbon",
                roaster: "Sample Roastery",
                origin: "Colombia",
                process: .honey,
                roast: .medium,
                brewMethod: .espresso,
                flavorTags: ["Blood Orange", "Caramel", "Milk Chocolate"],
                aromaScore: 8,
                acidityScore: 8,
                sweetnessScore: 9,
                bodyScore: 9,
                finishScore: 8,
                notes: "18g in → 38g out in 29s at 93°C. Syrupy crema, juicy citrus sweetness, zero harsh bitterness.",
                date: Date().addingTimeInterval(-86400 * 5)
            )
        ]
    }
}
