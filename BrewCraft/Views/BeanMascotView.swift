import SwiftUI

enum BeanMascotMood {
    case happy
    case thinking
    case proud
    case brewing
    case celebrating
}

/// Hand-crafted vector coffee bean mascot ("Pip") with animated steam wisps and expressive moods.
struct BeanMascotView: View {
    let mood: BeanMascotMood
    var size: CGFloat = 84
    @State private var floatOffset: CGFloat = 0
    @State private var steamPhase: Bool = false

    var body: some View {
        ZStack {
            // Soft warm halo
            Circle()
                .fill(
                    RadialGradient(
                        colors: [AppTheme.crema.opacity(0.24), AppTheme.crema.opacity(0.02)],
                        center: .center,
                        startRadius: size * 0.1,
                        endRadius: size * 0.62
                    )
                )
                .frame(width: size * 1.18, height: size * 1.18)

            // Gentle floating steam curls above Pip
            HStack(spacing: size * 0.12) {
                steamWisp
                    .offset(y: steamPhase ? -size * 0.06 : 0)
                steamWisp
                    .scaleEffect(0.82)
                    .offset(y: steamPhase ? -size * 0.09 : -size * 0.02)
            }
            .offset(y: -size * 0.44)
            .opacity(mood == .brewing || mood == .celebrating ? 0.85 : 0.48)

            // Roasted Coffee Bean Body
            ZStack {
                // Bean silhouette
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: 0x7A4728), Color(hex: 0x4A2917)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: size * 0.66, height: size * 0.80)
                    .overlay(
                        Capsule()
                            .stroke(Color(hex: 0x2F180D), lineWidth: max(2, size * 0.032))
                    )
                    .shadow(color: AppTheme.espresso.opacity(0.24), radius: 8, x: 0, y: 5)

                // Classic S-curve center bean crease at top
                BeanCreaseShape()
                    .stroke(Color(hex: 0x2E160B).opacity(0.6), style: StrokeStyle(lineWidth: max(2, size * 0.035), lineCap: .round))
                    .frame(width: size * 0.16, height: size * 0.22)
                    .offset(y: -size * 0.27)

                // Glossy roast highlight
                Capsule()
                    .fill(Color.white.opacity(0.18))
                    .frame(width: size * 0.11, height: size * 0.28)
                    .rotationEffect(.degrees(-14))
                    .offset(x: -size * 0.18, y: -size * 0.14)

                // Cute face
                VStack(spacing: size * 0.05) {
                    eyesView
                    mouthView
                }
                .offset(y: size * 0.06)

                // Rosy cheeks
                HStack(spacing: size * 0.30) {
                    Ellipse()
                        .fill(Color(hex: 0xE88B6A).opacity(0.55))
                        .frame(width: size * 0.12, height: size * 0.07)
                    Ellipse()
                        .fill(Color(hex: 0xE88B6A).opacity(0.55))
                        .frame(width: size * 0.12, height: size * 0.07)
                }
                .offset(y: size * 0.11)

                // Tiny Barista Apron emblem on lower belly
                if mood == .proud || mood == .brewing || mood == .celebrating {
                    RoundedRectangle(cornerRadius: size * 0.06, style: .continuous)
                        .fill(AppTheme.sage)
                        .frame(width: size * 0.34, height: size * 0.17)
                        .overlay(
                            Image(systemName: mood == .celebrating ? "star.fill" : "cup.and.saucer.fill")
                                .font(.system(size: size * 0.09, weight: .bold))
                                .foregroundColor(.white)
                        )
                        .offset(y: size * 0.28)
                }
            }
            .rotationEffect(.degrees(mood == .thinking ? -6 : (mood == .celebrating ? 5 : -3)))
            .offset(y: floatOffset)
        }
        .frame(width: size * 1.15, height: size * 1.15)
        .onAppear {
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                floatOffset = -size * 0.04
                steamPhase = true
            }
        }
    }

    private var steamWisp: some View {
        SteamCurlShape()
            .stroke(AppTheme.crema.opacity(0.55), style: StrokeStyle(lineWidth: max(1.6, size * 0.025), lineCap: .round))
            .frame(width: size * 0.10, height: size * 0.22)
    }

    @ViewBuilder
    private var eyesView: some View {
        switch mood {
        case .celebrating, .proud:
            HStack(spacing: size * 0.14) {
                ArcSmile(inverted: true)
                    .stroke(Color(hex: 0xFFF7EE), style: StrokeStyle(lineWidth: max(2, size * 0.035), lineCap: .round))
                    .frame(width: size * 0.12, height: size * 0.07)
                ArcSmile(inverted: true)
                    .stroke(Color(hex: 0xFFF7EE), style: StrokeStyle(lineWidth: max(2, size * 0.035), lineCap: .round))
                    .frame(width: size * 0.12, height: size * 0.07)
            }
        default:
            HStack(spacing: size * 0.16) {
                eyeDot
                eyeDot
            }
        }
    }

    private var eyeDot: some View {
        ZStack {
            Circle()
                .fill(Color(hex: 0xFFF7EE))
                .frame(width: size * 0.11, height: size * 0.11)
            Circle()
                .fill(Color(hex: 0x221008))
                .frame(width: size * 0.065, height: size * 0.065)
                .offset(x: mood == .thinking ? size * 0.015 : 0, y: mood == .thinking ? -size * 0.015 : 0)
            Circle()
                .fill(Color.white)
                .frame(width: size * 0.025, height: size * 0.025)
                .offset(x: -size * 0.018, y: -size * 0.018)
        }
    }

    @ViewBuilder
    private var mouthView: some View {
        switch mood {
        case .thinking:
            Capsule()
                .fill(Color(hex: 0xFFF7EE))
                .frame(width: size * 0.11, height: size * 0.028)
        case .celebrating:
            ArcSmile(inverted: false)
                .fill(Color(hex: 0xFFE3C2))
                .frame(width: size * 0.18, height: size * 0.10)
        default:
            ArcSmile(inverted: false)
                .stroke(Color(hex: 0xFFF7EE), style: StrokeStyle(lineWidth: max(2, size * 0.032), lineCap: .round))
                .frame(width: size * 0.16, height: size * 0.08)
        }
    }
}

private struct BeanCreaseShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addCurve(
            to: CGPoint(x: rect.midX, y: rect.maxY),
            control1: CGPoint(x: rect.maxX, y: rect.height * 0.35),
            control2: CGPoint(x: rect.minX, y: rect.height * 0.65)
        )
        return path
    }
}

private struct SteamCurlShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addCurve(
            to: CGPoint(x: rect.midX, y: rect.minY),
            control1: CGPoint(x: rect.minX, y: rect.height * 0.65),
            control2: CGPoint(x: rect.maxX, y: rect.height * 0.35)
        )
        return path
    }
}

private struct ArcSmile: Shape {
    let inverted: Bool

    func path(in rect: CGRect) -> Path {
        var path = Path()
        if inverted {
            path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
            path.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.maxY), control: CGPoint(x: rect.midX, y: rect.minY))
        } else {
            path.move(to: CGPoint(x: rect.minX, y: rect.minY))
            path.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.minY), control: CGPoint(x: rect.midX, y: rect.maxY))
        }
        return path
    }
}
