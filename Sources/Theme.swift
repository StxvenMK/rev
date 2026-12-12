import SwiftUI

enum Theme {
    static let bgTop = Color(hex: "504EC6")
    static let bgMid = Color(hex: "2D2C8F")
    static let bgBottom = Color(hex: "1C1C40")

    static let primaryText = Color.white
    static let secondaryText = Color.white.opacity(0.62)

    static let card = Color(hex: "212141")
    static let cardStroke = Color.white.opacity(0.05)
    static let pill = Color.white.opacity(0.10)

    static let tabBar = Color(hex: "30304C").opacity(0.72)

    static let positive = Color(hex: "1AC097")
    static let negative = Color(hex: "FF5363")

    static let systemBackground = Color(hex: "000000")
    static let elevatedBackground = Color(hex: "111112")
    static let foreground = Color(hex: "F4F4F4")
    static let hairline = Color.white.opacity(0.14)
    static let success = Color(hex: "1AC097")
    static let danger = Color(hex: "FF5363")
}

enum AeonikWeight {
    case medium, bold, black

    var postScriptName: String {
        switch self {
        case .medium: return "AeonikProRevolut-Medium"
        case .bold: return "AeonikProRevolut-Bold"
        case .black: return "AeonikProRevolut-Black"
        }
    }
}

extension Font {
    static func aeonik(_ size: CGFloat, _ weight: AeonikWeight = .medium) -> Font {
        .custom(weight.postScriptName, size: size, relativeTo: .body)
    }
}

extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)

        let r, g, b, a: Double
        switch cleaned.count {
        case 3:
            r = Double((value >> 8) & 0xF) / 15
            g = Double((value >> 4) & 0xF) / 15
            b = Double(value & 0xF) / 15
            a = 1
        case 6:
            r = Double((value >> 16) & 0xFF) / 255
            g = Double((value >> 8) & 0xFF) / 255
            b = Double(value & 0xFF) / 255
            a = 1
        case 8:
            r = Double((value >> 24) & 0xFF) / 255
            g = Double((value >> 16) & 0xFF) / 255
            b = Double((value >> 8) & 0xFF) / 255
            a = Double(value & 0xFF) / 255
        default:
            r = 1; g = 1; b = 1; a = 1
        }
        self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
    }
}

struct CardBackground: ViewModifier {
    var cornerRadius: CGFloat = 20
    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Theme.card)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Theme.cardStroke, lineWidth: 1)
            )
    }
}

extension View {
    func cardStyle(cornerRadius: CGFloat = 20) -> some View {
        modifier(CardBackground(cornerRadius: cornerRadius))
    }
}
