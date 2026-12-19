import UIKit

/// Tactile haptic feedback helper wrapping UIKit feedback generators.
final class HapticsManager {
    static let shared = HapticsManager()

    var isEnabled: Bool {
        get { !UserDefaults.standard.bool(forKey: "BrewCraft.hapticsDisabled") }
        set { UserDefaults.standard.set(!newValue, forKey: "BrewCraft.hapticsDisabled") }
    }

    private let lightGenerator = UIImpactFeedbackGenerator(style: .light)
    private let mediumGenerator = UIImpactFeedbackGenerator(style: .medium)
    private let selectionGenerator = UISelectionFeedbackGenerator()
    private let notificationGenerator = UINotificationFeedbackGenerator()

    private init() {
        lightGenerator.prepare()
        mediumGenerator.prepare()
        selectionGenerator.prepare()
        notificationGenerator.prepare()
    }

    func tap() {
        guard isEnabled else { return }
        lightGenerator.impactOccurred(intensity: 0.72)
        lightGenerator.prepare()
    }

    func selection() {
        guard isEnabled else { return }
        selectionGenerator.selectionChanged()
        selectionGenerator.prepare()
    }

    func impact() {
        guard isEnabled else { return }
        mediumGenerator.impactOccurred(intensity: 0.85)
        mediumGenerator.prepare()
    }

    func success() {
        guard isEnabled else { return }
        notificationGenerator.notificationOccurred(.success)
        notificationGenerator.prepare()
    }

    func error() {
        guard isEnabled else { return }
        notificationGenerator.notificationOccurred(.error)
        notificationGenerator.prepare()
    }
}
