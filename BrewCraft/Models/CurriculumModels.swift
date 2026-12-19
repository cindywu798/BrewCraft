import Foundation

/// Visual diagrams embedded in coffee lessons and reference views.
enum CoffeeDiagramKind: String, Codable, Hashable {
    case cherryAnatomy
    case coffeeBelt
    case processingComparison
    case roastCurve
    case grindSpectrum
    case extractionCompass
    case espressoLayers
    case milkFoam
    case cuppingProtocol
}

/// Interactive quiz formats supported inside QuizSessionView.
enum QuestionKind: String, Codable, Hashable {
    case multipleChoice
    case dialIn
    case mythBuster
    case sequenceOrder

    var badgeLabel: String {
        switch self {
        case .multipleChoice: return "CONCEPT CHECK"
        case .dialIn: return "BARISTA DIAL-IN"
        case .mythBuster: return "FACT OR MYTH"
        case .sequenceOrder: return "BREW SEQUENCE"
        }
    }

    var symbolName: String {
        switch self {
        case .multipleChoice: return "cup.and.saucer.fill"
        case .dialIn: return "slider.horizontal.3"
        case .mythBuster: return "sparkles"
        case .sequenceOrder: return "list.number"
        }
    }
}

/// Single interactive coffee question with detailed barista explanation.
struct CoffeeQuestion: Identifiable, Hashable {
    let id: String
    let lessonId: String
    let kind: QuestionKind
    let prompt: String
    let scenarioBanner: String?
    let choices: [String]
    /// For multipleChoice, dialIn, and mythBuster: index into `choices`.
    let correctIndex: Int
    /// For sequenceOrder: ordered tokens the learner must tap in exact sequence.
    let expectedSequence: [String]
    let hint: String
    let explanation: String

    init(
        id: String,
        lessonId: String,
        kind: QuestionKind,
        prompt: String,
        scenarioBanner: String? = nil,
        choices: [String] = [],
        correctIndex: Int = 0,
        expectedSequence: [String] = [],
        hint: String,
        explanation: String
    ) {
        self.id = id
        self.lessonId = lessonId
        self.kind = kind
        self.prompt = prompt
        self.scenarioBanner = scenarioBanner
        self.choices = choices
        self.correctIndex = correctIndex
        self.expectedSequence = expectedSequence
        self.hint = hint
        self.explanation = explanation
    }
}

/// Concept briefing card shown before a lesson's interactive quiz questions.
struct ConceptBriefing: Hashable {
    let headline: String
    let summary: String
    let keyTakeaways: [String]
    let baristaTip: String
    let tastingExample: String
    let diagram: CoffeeDiagramKind?
    let labPresetMethod: BrewMethod?
}

/// One lesson inside a curriculum unit.
struct CoffeeLesson: Identifiable, Hashable {
    let id: String
    let unitId: String
    let orderIndex: Int
    let title: String
    let subtitle: String
    let estimatedMinutes: Int
    let xpReward: Int
    let iconName: String
    let briefing: ConceptBriefing
    let questions: [CoffeeQuestion]
}

/// Thematic unit grouping 3 sequential coffee lessons.
struct CoffeeUnit: Identifiable, Hashable {
    let id: String
    let number: Int
    let title: String
    let subtitle: String
    let accentHex: UInt32
    let iconName: String
    let lessons: [CoffeeLesson]
}
