import Foundation
import SwiftUI

/// Interactive view model driving concept briefings and multi-format coffee quizzes.
@MainActor
final class QuizSessionViewModel: ObservableObject {
    enum Phase {
        case briefing
        case question
        case summary
    }

    let mode: QuizSessionMode
    let lesson: CoffeeLesson?
    let questions: [CoffeeQuestion]

    @Published var phase: Phase
    @Published var currentIndex: Int = 0

    // Selection state for Multiple Choice / Dial-In / Myth Buster
    @Published var selectedChoiceIndex: Int? = nil

    // Selection state for Sequence Order questions
    @Published var availableSequenceTokens: [String] = []
    @Published var selectedSequenceTokens: [String] = []

    // Feedback state
    @Published var hasSubmitted: Bool = false
    @Published var isCurrentCorrect: Bool = false
    @Published var showHint: Bool = false

    // Session metrics
    @Published var correctCount: Int = 0
    @Published var comboStreak: Int = 0
    @Published var bestCombo: Int = 0
    @Published var earnedXP: Int = 0
    @Published var missedQuestionIds: [String] = []
    @Published var masteredQuestionIds: [String] = []

    init(mode: QuizSessionMode, store: AppStore) {
        self.mode = mode
        switch mode {
        case .lesson(let l):
            self.lesson = l
            self.questions = l.questions
            self.phase = .briefing

        case .espressoSprint:
            self.lesson = nil
            self.questions = Array(CurriculumCatalog.allQuestions.shuffled().prefix(5))
            self.phase = .question

        case .mistakeReview:
            self.lesson = nil
            let mistakeSet = Set(store.profile.mistakeQuestionIds)
            let matched = CurriculumCatalog.allQuestions.filter { mistakeSet.contains($0.id) }
            if matched.isEmpty {
                self.questions = Array(CurriculumCatalog.allQuestions.shuffled().prefix(5))
            } else {
                self.questions = Array(matched.shuffled().prefix(6))
            }
            self.phase = .question

        case .randomCuppingQuiz:
            self.lesson = nil
            let dialIns = CurriculumCatalog.allQuestions.filter { $0.kind == .dialIn || $0.kind == .mythBuster }
            self.questions = Array(dialIns.shuffled().prefix(6))
            self.phase = .question
        }

        prepareQuestionState()
    }

    var currentQuestion: CoffeeQuestion? {
        guard currentIndex >= 0 && currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }

    var progressFraction: Double {
        guard !questions.isEmpty else { return 1.0 }
        let completed = hasSubmitted ? currentIndex + 1 : currentIndex
        return Double(completed) / Double(questions.count)
    }

    var canSubmit: Bool {
        guard let q = currentQuestion, !hasSubmitted else { return false }
        switch q.kind {
        case .sequenceOrder:
            return selectedSequenceTokens.count == q.expectedSequence.count
        default:
            return selectedChoiceIndex != nil
        }
    }

    func startQuestionsFromBriefing() {
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        phase = .question
        prepareQuestionState()
    }

    func selectChoice(_ index: Int) {
        guard !hasSubmitted else { return }
        SoundManager.shared.playTap()
        HapticsManager.shared.selection()
        selectedChoiceIndex = index
    }

    func appendSequenceToken(_ token: String) {
        guard !hasSubmitted else { return }
        guard let idx = availableSequenceTokens.firstIndex(of: token) else { return }
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        availableSequenceTokens.remove(at: idx)
        selectedSequenceTokens.append(token)
    }

    func removeSequenceToken(at index: Int) {
        guard !hasSubmitted, index >= 0 && index < selectedSequenceTokens.count else { return }
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        let token = selectedSequenceTokens.remove(at: index)
        availableSequenceTokens.append(token)
    }

    func clearSequence() {
        guard !hasSubmitted, let q = currentQuestion else { return }
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        selectedSequenceTokens = []
        availableSequenceTokens = deterministicShuffle(q.expectedSequence, seed: q.id)
    }

    func submitAnswer() {
        guard let q = currentQuestion, canSubmit else { return }

        let correct: Bool
        switch q.kind {
        case .sequenceOrder:
            correct = selectedSequenceTokens == q.expectedSequence
        default:
            correct = selectedChoiceIndex == q.correctIndex
        }

        hasSubmitted = true
        isCurrentCorrect = correct

        if correct {
            correctCount += 1
            comboStreak += 1
            bestCombo = max(bestCombo, comboStreak)
            let bonus = min(comboStreak - 1, 3) * 3
            earnedXP += 12 + bonus
            masteredQuestionIds.append(q.id)
            SoundManager.shared.playCorrect(combo: comboStreak)
            HapticsManager.shared.success()
        } else {
            comboStreak = 0
            earnedXP += 3
            missedQuestionIds.append(q.id)
            SoundManager.shared.playWrong()
            HapticsManager.shared.error()
        }
    }

    func advance(store: AppStore) {
        if currentIndex + 1 < questions.count {
            currentIndex += 1
            prepareQuestionState()
            SoundManager.shared.playTap()
            HapticsManager.shared.tap()
        } else {
            if let lesson = lesson {
                earnedXP += max(15, lesson.xpReward / 2)
            }
            store.recordQuizCompletion(
                lessonId: lesson?.id,
                correctCount: correctCount,
                totalCount: questions.count,
                earnedXP: earnedXP,
                missedIds: missedQuestionIds,
                masteredIds: masteredQuestionIds
            )
            phase = .summary
            SoundManager.shared.playVictory()
            HapticsManager.shared.success()
        }
    }

    var accuracyPercent: Int {
        guard !questions.isEmpty else { return 100 }
        return Int((Double(correctCount) / Double(questions.count) * 100.0).rounded())
    }

    var earnedStars: Int {
        let ratio = questions.isEmpty ? 1.0 : Double(correctCount) / Double(questions.count)
        if ratio >= 0.99 { return 3 }
        if ratio >= 0.70 { return 2 }
        return 1
    }

    private func prepareQuestionState() {
        selectedChoiceIndex = nil
        selectedSequenceTokens = []
        hasSubmitted = false
        isCurrentCorrect = false
        showHint = false

        if let q = currentQuestion, q.kind == .sequenceOrder {
            availableSequenceTokens = deterministicShuffle(q.expectedSequence, seed: q.id)
        } else {
            availableSequenceTokens = []
        }
    }

    /// Ensures sequence tokens never start in already-solved order.
    private func deterministicShuffle(_ items: [String], seed: String) -> [String] {
        guard items.count > 1 else { return items }
        var copy = items
        var hash = seed.unicodeScalars.reduce(5381) { (($0 << 5) &+ $0) &+ Int($1.value) }
        for i in stride(from: copy.count - 1, through: 1, by: -1) {
            hash = (hash &* 1103515245 &+ 12345) & 0x7fffffff
            let j = hash % (i + 1)
            if i != j {
                copy.swapAt(i, j)
            }
        }
        if copy == items {
            copy.swapAt(0, copy.count - 1)
        }
        return copy
    }
}
