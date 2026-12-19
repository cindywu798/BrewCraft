import SwiftUI

extension Color {
    init(hex: UInt32, opacity: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: opacity)
    }
}

/// Warm Specialty Roastery & Third-Wave Cafe visual system.
enum AppTheme {
    // Warm Paper & Cream Surfaces
    static let canvas = Color(hex: 0xFBF7F2)
    static let card = Color.white
    static let subtleSurface = Color(hex: 0xF3EAE0)
    static let warmSand = Color(hex: 0xEFE2D3)
    static let border = Color(hex: 0xE6D8C8)

    // Ink & Typography
    static let textPrimary = Color(hex: 0x26160E)
    static let textSecondary = Color(hex: 0x6E5849)
    static let textMuted = Color(hex: 0x9C8778)

    // Brand Roast & Crema Accents
    static let espresso = Color(hex: 0x4A2C1D)
    static let espressoDeep = Color(hex: 0x2D180E)
    static let crema = Color(hex: 0xC67B38)
    static let cremaDeep = Color(hex: 0x9B5B22)
    static let honey = Color(hex: 0xD99B26)

    // Botanical & Tasting Accents
    static let sage = Color(hex: 0x3B7A57)
    static let sageDeep = Color(hex: 0x27583D)
    static let berry = Color(hex: 0xB8434A)
    static let berryDeep = Color(hex: 0x8A2D33)
    static let slate = Color(hex: 0x3D6B82)
    static let darkConsole = Color(hex: 0x1F1510)
    static let darkConsoleCard = Color(hex: 0x2B1E17)
}

/// Tactile 3D café-button style with crisp press feedback.
struct TactileButtonStyle: ButtonStyle {
    let fill: Color
    let shadow: Color
    var foreground: Color = .white
    var cornerRadius: CGFloat = 16

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .bold, design: .rounded))
            .foregroundColor(foreground)
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(shadow)
                        .offset(y: configuration.isPressed ? 1 : 4)
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(fill)
                        .offset(y: configuration.isPressed ? 3 : 0)
                }
            )
            .scaleEffect(configuration.isPressed ? 0.99 : 1.0)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
            .padding(.bottom, 4)
    }
}

/// Reusable warm editorial card surface.
struct CafeCardModifier: ViewModifier {
    var padding: CGFloat = 16
    var cornerRadius: CGFloat = 20

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(AppTheme.card)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(AppTheme.border, lineWidth: 1.2)
            )
            .shadow(color: AppTheme.espresso.opacity(0.05), radius: 10, x: 0, y: 4)
    }
}

extension View {
    func cafeCard(padding: CGFloat = 16, cornerRadius: CGFloat = 20) -> some View {
        modifier(CafeCardModifier(padding: padding, cornerRadius: cornerRadius))
    }
}

/// Compact pill badge used for origins, processes, roast levels, and categories.
struct CoffeePill: View {
    let text: String
    let tint: Color
    var icon: String? = nil

    var body: some View {
        HStack(spacing: 4) {
            if let icon = icon {
                Image(systemName: icon)
                    .font(.system(size: 10, weight: .bold))
            }
            Text(text)
                .font(.system(size: 11, weight: .bold, design: .rounded))
        }
        .foregroundColor(tint)
        .padding(.horizontal, 9)
        .padding(.vertical, 4)
        .background(tint.opacity(0.12))
        .clipShape(Capsule())
    }
}

/// Clean section heading with subtle uppercase kicker.
struct SectionKicker: View {
    let kicker: String
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(kicker.uppercased())
                .font(.system(size: 11, weight: .heavy, design: .rounded))
                .tracking(0.8)
                .foregroundColor(AppTheme.cremaDeep)
            Text(title)
                .font(.system(size: 20, weight: .heavy, design: .rounded))
                .foregroundColor(AppTheme.textPrimary)
        }
    }
}
