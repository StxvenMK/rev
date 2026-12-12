import SwiftUI

@main
struct RevolutCloneApp: App {
    var body: some Scene {
        WindowGroup {
            AppRoot()
                .preferredColorScheme(.dark)
        }
    }
}

private struct AppRoot: View {
    @State private var showSplash = !DebugLaunch.isScreenshotRun

    var body: some View {
        ZStack {
            RootView()

            if showSplash {
                SplashView()
                    .transition(.opacity)
                    .zIndex(1)
            }
        }
        .task {
            guard showSplash else { return }
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            withAnimation(.easeOut(duration: 0.35)) {
                showSplash = false
            }
        }
    }
}

private struct SplashView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            Image("RevolutWordmark")
                .resizable()
                .scaledToFit()
                .frame(width: UIScreen.main.bounds.width * 0.5)
                .foregroundStyle(.white)
        }
    }
}
