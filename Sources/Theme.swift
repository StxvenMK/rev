import SwiftUI

enum Theme {
    static let bgTop = Color(hex: "4A48C4")
    static let bgMid = Color(hex: "29287E")
    static let bgBottom = Color(hex: "17172F")

    static let primaryText = Color.white
    static let secondaryText = Color.white.opacity(0.62)

    static let card = Color(hex: "1D1D39")
    static let cardStroke = Color.white.opacity(0.05)
    static let pill = Color.white.opacity(0.10)

    static let tabBar = Color(hex: "28283F").opacity(0.80)
    static let tabBarDark = Color(hex: "1E1E21").opacity(0.92)

    static let darkPage = Color(hex: "0A0A0B")
    static let darkCard = Color(hex: "17171A")
    static let darkCardRaised = Color(hex: "212124")
    static let darkSecondary = Color(hex: "8C8C92")
    static let darkStroke = Color.white.opacity(0.06)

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
    case regular, medium, bold, black

    var postScriptName: String {
        switch self {
        case .regular, .medium: return "AeonikProRevolut-Medium"
        case .bold: return "AeonikProRevolut-Bold"
        case .black: return "AeonikProRevolut-Black"
        }
    }
}

extension Font {
    static func aeonik(_ size: CGFloat, _ weight: AeonikWeight = .medium) -> Font {
        .custom(weight.postScriptName, fixedSize: size)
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

struct DarkCardBackground: ViewModifier {
    var cornerRadius: CGFloat = 24
    var fill: Color = Theme.darkCard

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(fill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Theme.darkStroke, lineWidth: 1)
            )
    }
}

extension View {
    func darkCardStyle(cornerRadius: CGFloat = 24, fill: Color = Theme.darkCard) -> some View {
        modifier(DarkCardBackground(cornerRadius: cornerRadius, fill: fill))
    }
}
