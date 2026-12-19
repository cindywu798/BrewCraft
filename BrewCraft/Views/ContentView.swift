import SwiftUI

enum MainTab: Hashable {
    case learn
    case brewLab
    case tasting
    case reference
    case profile
}

/// Root navigation shell connecting Learn, Brew Lab, Tasting, Reference, and Profile tabs + first-launch onboarding.
struct ContentView: View {
    @EnvironmentObject private var store: AppStore
    @State private var selectedTab: MainTab = .learn
    @State private var activeSession: QuizSessionMode? = nil

    var body: some View {
        Group {
            if !store.profile.hasCompletedOnboarding {
                OnboardingView()
            } else {
                TabView(selection: $selectedTab) {
                    LearnTabView(
                        onStartSession: { mode in
                            startSession(mode)
                        },
                        onOpenBrewLab: { method in
                            openBrewLab(method)
                        }
                    )
                    .tabItem {
                        Label("Learn", systemImage: "book.fill")
                    }
                    .tag(MainTab.learn)

                    BrewLabTabView()
                        .tabItem {
                            Label("Brew Lab", systemImage: "slider.horizontal.3")
                        }
                        .tag(MainTab.brewLab)

                    TastingTabView()
                        .tabItem {
                            Label("Tasting", systemImage: "sparkles")
                        }
                        .tag(MainTab.tasting)

                    ReferenceTabView(
                        onLoadInBrewLab: { method in
                            openBrewLab(method)
                        }
                    )
                    .tabItem {
                        Label("Atlas", systemImage: "cup.and.saucer.fill")
                    }
                    .tag(MainTab.reference)

                    ProfileTabView(
                        onStartSession: { mode in
                            startSession(mode)
                        }
                    )
                    .tabItem {
                        Label("Profile", systemImage: "person.crop.circle.fill")
                    }
                    .tag(MainTab.profile)
                }
                .tint(AppTheme.cremaDeep)
                .fullScreenCover(item: $activeSession) { mode in
                    QuizSessionView(
                        mode: mode,
                        store: store,
                        onOpenBrewLab: { method in
                            activeSession = nil
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                                openBrewLab(method)
                            }
                        }
                    )
                }
            }
        }
    }

    private func startSession(_ mode: QuizSessionMode) {
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        activeSession = mode
    }

    private func openBrewLab(_ method: BrewMethod) {
        SoundManager.shared.playTap()
        HapticsManager.shared.tap()
        store.pendingLabMethod = method
        selectedTab = .brewLab
    }
}

/// First-launch café notebook onboarding experience in idiomatic English.
private struct OnboardingView: View {
    @EnvironmentObject private var store: AppStore
    @State private var learnerName: String = ""
    @State private var selectedBackground: CoffeeBackground = .curious

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: 0xF5E9DC), AppTheme.canvas, Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 22) {
                    BeanMascotView(mood: .happy, size: 102)
                        .padding(.top, 18)

                    VStack(spacing: 8) {
                        Text("Welcome to BrewCraft")
                            .font(.system(size: 31, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textPrimary)
                            .multilineTextAlignment(.center)
                        Text("Master specialty coffee in English—from Ethiopian terroir and roasting curves to 9-bar espresso, pour-over extraction, and tasting notes.")
                            .font(.system(size: 15, weight: .medium, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 6)
                    }

                    // Feature highlights preview strip
                    HStack(spacing: 8) {
                        onboardingBadge(icon: "book.fill", label: "24 Lessons", tint: AppTheme.sage)
                        onboardingBadge(icon: "slider.horizontal.3", label: "Brew Lab", tint: AppTheme.cremaDeep)
                        onboardingBadge(icon: "sparkles", label: "Flavor Wheel", tint: AppTheme.berry)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("YOUR BARISTA NAME (OPTIONAL)")
                            .font(.system(size: 11, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)
                        TextField("e.g., Clara, Alex, Pour-Over Explorer", text: $learnerName)
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 12)
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .stroke(AppTheme.border, lineWidth: 1.5)
                            )
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Text("YOUR COFFEE JOURNEY")
                            .font(.system(size: 11, weight: .heavy, design: .rounded))
                            .foregroundColor(AppTheme.textSecondary)

                        ForEach(CoffeeBackground.allCases) { bg in
                            let isSelected = selectedBackground == bg
                            Button {
                                SoundManager.shared.playTap()
                                HapticsManager.shared.selection()
                                selectedBackground = bg
                            } label: {
                                HStack(spacing: 12) {
                                    Image(systemName: bg.symbolName)
                                        .font(.system(size: 18, weight: .bold))
                                        .foregroundColor(isSelected ? .white : AppTheme.cremaDeep)
                                        .frame(width: 42, height: 42)
                                        .background(isSelected ? AppTheme.espresso : AppTheme.subtleSurface)
                                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(bg.title)
                                            .font(.system(size: 15, weight: .bold, design: .rounded))
                                            .foregroundColor(AppTheme.textPrimary)
                                        Text(bg.subtitle)
                                            .font(.system(size: 12.5, weight: .medium, design: .rounded))
                                            .foregroundColor(AppTheme.textSecondary)
                                            .fixedSize(horizontal: false, vertical: true)
                                    }

                                    Spacer()

                                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                                        .font(.system(size: 20, weight: .semibold))
                                        .foregroundColor(isSelected ? AppTheme.cremaDeep : AppTheme.border)
                                }
                                .padding(13)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                        .stroke(isSelected ? AppTheme.cremaDeep : AppTheme.border, lineWidth: isSelected ? 2 : 1.2)
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    Button {
                        SoundManager.shared.playVictory()
                        HapticsManager.shared.success()
                        store.completeOnboarding(name: learnerName, background: selectedBackground)
                    } label: {
                        HStack(spacing: 8) {
                            Text("Start Brewing & Learning")
                            Image(systemName: "arrow.right.circle.fill")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(TactileButtonStyle(fill: AppTheme.espresso, shadow: AppTheme.espressoDeep))
                    .padding(.top, 4)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 36)
                .frame(maxWidth: 560)
                .frame(maxWidth: .infinity)
            }
        }
    }

    private func onboardingBadge(icon: String, label: String, tint: Color) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .bold))
            Text(label)
                .font(.system(size: 12, weight: .bold, design: .rounded))
        }
        .foregroundColor(tint)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(tint.opacity(0.25), lineWidth: 1.2)
        )
    }
}
