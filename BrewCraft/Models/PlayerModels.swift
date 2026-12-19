import Foundation

/// Learner experience level chosen during onboarding.
enum CoffeeBackground: String, CaseIterable, Identifiable, Codable {
    case curious
    case homeBrewer
    case aspiringBarista

    var id: String { rawValue }

    var title: String {
        switch self {
        case .curious: return "Coffee Curious"
        case .homeBrewer: return "Home Brewer"
        case .aspiringBarista: return "Aspiring Barista"
        }
    }

    var subtitle: String {
        switch self {
        case .curious: return "I love drinking coffee and want to understand beans, menus & flavor notes."
        case .homeBrewer: return "I brew pour-over, French press, or AeroPress and want better consistency."
        case .aspiringBarista: return "I want to master espresso extraction, milk texturing, and cupping vocabulary."
        }
    }

    var symbolName: String {
        switch self {
        case .curious: return "cup.and.saucer.fill"
        case .homeBrewer: return "drop.triangle.fill"
        case .aspiringBarista: return "flame.fill"
        }
    }
}

/// Mastery state of a completed lesson.
struct LessonProgress: Codable, Hashable {
    var completed: Bool = false
    var stars: Int = 0 // 0...3
    var bestAccuracy: Double = 0.0
    var attempts: Int = 0
}

/// Barista career rank unlocked by earning XP.
struct BaristaRank: Hashable {
    let title: String
    let minXP: Int
    let nextXP: Int?
    let badgeSymbol: String

    static let ladder: [BaristaRank] = [
        BaristaRank(title: "Coffee Curious", minXP: 0, nextXP: 150, badgeSymbol: "cup.and.saucer"),
        BaristaRank(title: "Home Brewer", minXP: 150, nextXP: 400, badgeSymbol: "drop.triangle.fill"),
        BaristaRank(title: "Pour-Over Artisan", minXP: 400, nextXP: 800, badgeSymbol: "timer"),
        BaristaRank(title: "Espresso Technician", minXP: 800, nextXP: 1350, badgeSymbol: "flame.fill"),
        BaristaRank(title: "Sensory Cupper", minXP: 1350, nextXP: 2000, badgeSymbol: "sparkles"),
        BaristaRank(title: "Head Roaster", minXP: 2000, nextXP: 2800, badgeSymbol: "sun.max.fill"),
        BaristaRank(title: "Q-Grader Master", minXP: 2800, nextXP: nil, badgeSymbol: "crown.fill")
    ]

    static func rank(for xp: Int) -> BaristaRank {
        ladder.last(where: { xp >= $0.minXP }) ?? ladder[0]
    }
}

/// Unlockable achievement badge displayed in ProfileTabView.
struct BadgeDefinition: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let symbolName: String
    let accentHex: UInt32
}

/// Persisted learner progress stored in UserDefaults.
struct PlayerProfile: Codable {
    var hasCompletedOnboarding: Bool = false
    var learnerName: String = ""
    var background: CoffeeBackground = .curious
    var totalXP: Int = 0
    var streakDays: Int = 1
    var lastStudyDateString: String = ""
    var dailyXPGoal: Int = 60
    var todayXP: Int = 0
    var totalQuestionsAnswered: Int = 0
    var totalQuestionsCorrect: Int = 0
    var lessonProgress: [String: LessonProgress] = [:]
    var mistakeQuestionIds: [String] = []
    var completedChallengeIds: [String] = []
    var guidedBrewsCompleted: Int = 0

    var accuracyPercent: Int {
        guard totalQuestionsAnswered > 0 else { return 0 }
        return Int((Double(totalQuestionsCorrect) / Double(totalQuestionsAnswered) * 100.0).rounded())
    }

    var completedLessonCount: Int {
        lessonProgress.values.filter { $0.completed }.count
    }

    var totalStars: Int {
        lessonProgress.values.reduce(0) { $0 + $1.stars }
    }
}

/// Launch mode for QuizSessionView.
enum QuizSessionMode: Identifiable, Hashable {
    case lesson(CoffeeLesson)
    case espressoSprint
    case mistakeReview
    case randomCuppingQuiz

    var id: String {
        switch self {
        case .lesson(let lesson): return "lesson-\(lesson.id)"
        case .espressoSprint: return "espresso-sprint"
        case .mistakeReview: return "mistake-review"
        case .randomCuppingQuiz: return "random-cupping"
        }
    }

    var title: String {
        switch self {
        case .lesson(let lesson): return lesson.title
        case .espressoSprint: return "5-Question Espresso Sprint"
        case .mistakeReview: return "Mistake Refresher"
        case .randomCuppingQuiz: return "Barista Blind Tasting"
        }
    }
}
