import SwiftUI

struct WalletCardItem: Identifiable {
    let id = UUID()
    let name: String
    let subtitle: String
    let style: MiniCard.Style
    let frozen: Bool
}

extension WalletCardItem {
    static let all: [WalletCardItem] = [
        .init(name: "Disposable", subtitle: "Regenerates details after each use", style: .disposable, frozen: false),
        .init(name: "Revolut Pay", subtitle: "A secure 1-click checkout", style: .revolutPay, frozen: false),
        .init(name: "New main", subtitle: "••5933, 09/31", style: .blue, frozen: false),
        .init(name: "Physical", subtitle: "••8631, 08/27", style: .pink, frozen: false),
        .init(name: "YouTube Premium", subtitle: "••3804, 05/27", style: .slate, frozen: false),
        .init(name: "Real Debrid", subtitle: "••8599, 12/29", style: .lime, frozen: false),
        .init(name: "Aws", subtitle: "••7056, 05/30", style: .slate, frozen: false),
        .init(name: "Guy", subtitle: "Card is frozen", style: .indigo, frozen: true),
        .init(name: "Tanatswa", subtitle: "Card is frozen", style: .dark, frozen: true),
        .init(name: "Ali", subtitle: "••6141, 10/31", style: .blue, frozen: false)
    ]
}

struct MiniCard: View {
    enum Style {
        case disposable, revolutPay, blue, pink, slate, lime, indigo, dark
    }

    let style: Style

    private var gradient: [Color] {
        switch style {
        case .disposable: return [Color(hex: "2E2E33"), Color(hex: "6E6E75")]
        case .revolutPay: return [.white, .white]
        case .blue: return [Color(hex: "1E2BE8"), Color(hex: "3040FF")]
        case .pink: return [Color(hex: "E24C8C"), Color(hex: "3B3BE0")]
        case .slate: return [Color(hex: "66727C"), Color(hex: "8A98A3")]
        case .lime: return [Color(hex: "D7E81F"), Color(hex: "EAF63A")]
        case .indigo: return [Color(hex: "26268F"), Color(hex: "3E3ED0")]
        case .dark: return [Color(hex: "3A3A44"), Color(hex: "52525E")]
        }
    }

    private var isSlateLike: Bool {
        switch style {
        case .slate, .disposable, .dark: return true
        default: return false
        }
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .fill(LinearGradient(colors: gradient, startPoint: .topLeading, endPoint: .bottomTrailing))

            if style == .revolutPay {
                Text("R Pay")
                    .font(.aeonik(13, .black))
                    .foregroundStyle(.black)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                    .padding(.leading, 8)
            } else {
                Text("R")
                    .font(.aeonik(11, .black))
                    .foregroundStyle(.white.opacity(0.92))
                    .padding(.top, 4)
                    .padding(.trailing, 6)
            }

            if style != .revolutPay {
                Group {
                    switch style {
                    case .slate:
                        HStack(spacing: -3) {
                            Circle().fill(Color(hex: "F79E1B")).frame(width: 9, height: 9)
                            Circle().fill(Color(hex: "EB001B")).frame(width: 9, height: 9)
                        }
                    default:
                        Text("VISA")
                            .font(.system(size: 6, weight: .heavy, design: .serif))
                            .italic()
                            .foregroundStyle(style == .lime ? Color.black : Color.white)
                    }
                }
                .padding(.trailing, 5)
                .padding(.bottom, 4)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
            }
        }
        .frame(width: 52, height: 36)
        .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .stroke(Color.black.opacity(0.08), lineWidth: 0.5)
        )
    }
}

struct WalletView: View {
    var onClose: () -> Void

    var body: some View {
        ZStack(alignment: .bottom) {
            SheetBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    SheetCloseButton(action: onClose)
                    SheetTitle(text: "Wallet")

                    VStack(spacing: 0) {
                        ForEach(Array(WalletCardItem.all.enumerated()), id: \.element.id) { index, item in
                            WalletRow(item: item)
                            if index < WalletCardItem.all.count - 1 {
                                Rectangle()
                                    .fill(Color.white.opacity(0.04))
                                    .frame(height: 1)
                                    .padding(.leading, 84)
                            }
                        }
                    }
                    .padding(.vertical, 6)
                    .panel(radius: 26)

                    ATMCard()

                    Color.clear.frame(height: 100)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 18)
                .padding(.top, 8)
            }

            Button {} label: {
                HStack(spacing: 8) {
                    AssetIcon(name: "icn_24_plus", size: 18)
                        .font(.system(size: 17, weight: .semibold))
                    Text("Add new")
                        .font(.aeonik(17, .bold))
                }
                .foregroundStyle(.black)
                .padding(.horizontal, 26)
                .frame(height: 52)
                .background(Capsule().fill(.white))
            }
            .buttonStyle(.plain)
            .padding(.bottom, 10)
        }
    }
}

struct WalletRow: View {
    let item: WalletCardItem

    var body: some View {
        HStack(spacing: 16) {
            ZStack(alignment: .bottomLeading) {
                MiniCard(style: item.style)
                if item.frozen {
                    Image(systemName: "snowflake")
                        .font(.system(size: 7, weight: .black))
                        .foregroundStyle(.white)
                        .frame(width: 18, height: 18)
                        .background(Circle().fill(Color(hex: "FF5449")))
                        .offset(x: -4, y: 6)
                }
            }
            .frame(width: 52, height: 44)

            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.aeonik(18, .bold))
                    .foregroundStyle(.white)
                Text(item.subtitle)
                    .font(.aeonik(14))
                    .foregroundStyle(.white.opacity(0.66))
                    .lineLimit(1)
            }

            Spacer(minLength: 8)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 11)
    }
}

struct ATMCard: View {
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [Color(hex: "2F5F45"), Color(hex: "274A3A"), Color(hex: "1B241F")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            HStack(spacing: 0) {
                ForEach(0..<9, id: \.self) { i in
                    Circle()
                        .stroke(Color.white.opacity(0.10), lineWidth: 1)
                        .frame(width: CGFloat(46 + (i % 4) * 26))
                        .offset(x: CGFloat((i % 5) * 40) - 60, y: CGFloat((i / 3) * 34) - 70)
                }
            }
            .clipped()
            .allowsHitTesting(false)

            HStack {
                Text("Find ATMs nearby")
                    .font(.aeonik(17, .bold))
                    .foregroundStyle(.white)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(.white.opacity(0.9))
            }
            .padding(16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 116)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(alignment: .topLeading) {
            Text("Hartfield")
                .font(.system(size: 9, weight: .semibold))
                .foregroundStyle(.white.opacity(0.35))
                .padding(12)
        }
    }
}
