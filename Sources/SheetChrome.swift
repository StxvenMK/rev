import SwiftUI

struct SheetBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                stops: [
                    .init(color: Color(hex: "26265F"), location: 0.00),
                    .init(color: Color(hex: "24245C"), location: 0.14),
                    .init(color: Color(hex: "1E1E4A"), location: 0.34),
                    .init(color: Color(hex: "1A1A2C"), location: 0.66),
                    .init(color: Color(hex: "17172A"), location: 1.00)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            RadialGradient(
                colors: [Color(hex: "5A58CC").opacity(0.22), .clear],
                center: UnitPoint(x: 0.5, y: 0.02),
                startRadius: 0,
                endRadius: 320
            )
        }
        .ignoresSafeArea()
    }
}

struct SheetCloseButton: View {
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "xmark")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 44, height: 44)
                .background(Circle().fill(Color.white.opacity(0.12)))
                .overlay(Circle().stroke(Color.white.opacity(0.10), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

struct SheetTitle: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.aeonik(38, .black))
            .foregroundStyle(.white)
            .padding(.top, 6)
    }
}

struct GlassPill: View {
    var body: some View {
        Capsule()
            .fill(Color.white.opacity(0.10))
            .overlay(Capsule().stroke(Color.white.opacity(0.08), lineWidth: 1))
    }
}

struct PanelBackground: ViewModifier {
    var radius: CGFloat = 24

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .fill(Color.white.opacity(0.07))
            )
            .overlay(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .stroke(Color.white.opacity(0.06), lineWidth: 1)
            )
    }
}

extension View {
    func panel(radius: CGFloat = 24) -> some View {
        modifier(PanelBackground(radius: radius))
    }
}
