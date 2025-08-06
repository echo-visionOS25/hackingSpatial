//
//  ContentView.swift
//  echo
//
//  Created by Event on 6/8/25.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct ContentView: View {
    @State private var appState: AppState = .welcome
    @State private var glowAmount: CGFloat = 0.3
    @State private var isImmersive = false

    var body: some View {
        ZStack {
            switch appState {
            case .welcome:
                WelcomeView(glowAmount: $glowAmount) {
                    appState = .songInfo
                }

            case .songInfo:
                SongInfoView {
                    appState = .tutorial
                }

            case .tutorial:
                TutorialView {
                    appState = .experienceMode
                }

            case .experienceMode:
                ExperienceModeView { immersive in
                    isImmersive = immersive
                    appState = .piano
                }

            case .piano:
                PianoView(isImmersive: isImmersive)
            }
        }
        .onAppear {
            withAnimation(Animation.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                glowAmount = 1.0
            }
        }
    }
}

enum AppState {
    case welcome, songInfo, tutorial, experienceMode, piano
}

// MARK: - Welcome Screen
struct WelcomeView: View {
    @Binding var glowAmount: CGFloat
    var onTap: () -> Void

    var body: some View {
        VStack(spacing: 30) {
            Text("🎶 Welcome to Echo App")
                .font(.system(size: 50, weight: .bold))
                .foregroundColor(.white)

            Text("Tap anywhere to begin")
                .font(.system(size: 22, weight: .medium))
                .foregroundColor(.white.opacity(0.9))
                .shadow(color: .cyan.opacity(glowAmount), radius: 20)
                .shadow(color: .cyan.opacity(glowAmount * 0.6), radius: 40)
                .shadow(color: .cyan.opacity(glowAmount * 0.3), radius: 60)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(Color.black)
        .contentShape(Rectangle())
        .onTapGesture {
            onTap()
        }
    }
}

// MARK: - Song Info
struct SongInfoView: View {
    var onNext: () -> Void

    var body: some View {
        VStack(spacing: 30) {
            Text("Let's play...")
                .font(.system(size: 30))
                .padding(.top)

            Text("🌟 Twinkle Twinkle Little Star 🌟")
                .font(.system(size: 38, weight: .bold))
                .multilineTextAlignment(.center)
                .padding()

            Text("Press Next to continue")
                .font(.system(size: 20))

            Button("Next") {
                onNext()
            }
            .font(.title2)
            .padding()
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(Color.white)
    }
}

// MARK: - Tutorial
struct TutorialView: View {
    var onStart: () -> Void

    var body: some View {
        VStack(spacing: 25) {
            Text("🎹 Tutorial")
                .font(.system(size: 32, weight: .bold))

            Text("• Follow the glowing keys\n• Pinch to play notes\n• Try to keep up with the melody")
                .multilineTextAlignment(.center)
                .font(.system(size: 20))
                .padding()

            Button("Start!") {
                onStart()
            }
            .font(.title2)
            .padding()
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(Color.white)
    }
}

// MARK: - Experience Mode Selection
struct ExperienceModeView: View {
    var onSelectMode: (_ isImmersive: Bool) -> Void

    var body: some View {
        VStack(spacing: 30) {
            Text("Choose Experience Mode")
                .font(.title2)

            Button("🌌 Immersive View") {
                onSelectMode(true)
            }
            .buttonStyle(.borderedProminent)

            Button("🪟 Real World Overlay") {
                onSelectMode(false)
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(Color.white)
    }
}

// MARK: - Piano View
struct PianoView: View {
    let isImmersive: Bool

    var body: some View {
        ZStack {
            if isImmersive {
                LinearGradient(
                    colors: [.purple, .black],
                    startPoint: .top,
                    endPoint: .bottom
                ).ignoresSafeArea()
            } else {
                Color.clear.ignoresSafeArea()
            }

            VStack(spacing: 20) {
                Text("🎹 Piano Mode")
                    .font(.largeTitle)
                    .foregroundColor(isImmersive ? .white : .black)

                Text(isImmersive ? "Immersive Mode" : "Real World Overlay")
                    .foregroundColor(isImmersive ? .white.opacity(0.8) : .gray)

                RoundedRectangle(cornerRadius: 12)
                    .fill(isImmersive ? Color.white.opacity(0.3) : Color.gray.opacity(0.2))
                    .frame(height: 200)
                    .overlay(Text("🎶 3D Piano UI Here").foregroundColor(.primary))
            }
            .padding()
        }
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
}
