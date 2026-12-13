import SwiftUI

struct WalletCardItem: Identifiable {
    let id = UUID()
    let name: String
    let subtitle: String
    let style: MiniCard.Style
    let frozen: Bool

    var art: String? {
        switch name {
        case "Physical": return "card-physical"
        case "YouTube Premium": return "card-youtube"
        case "Real Debrid": return "card-realdebrid"
        case "Aws": return "card-aws"
        case "Guy": return "card-guy"
        case "Tanatswa": return "card-tanatswa"
        case "Ali": return "card-ali"
        default: return nil
        }
    }
}

extension WalletCardItem {
    static let all: [WalletCardItem] = [
        .init(name: "Disposable", subtitle: "Regenerates details after each use", style: .disposable, frozen: false),
        .init(name: "Revolut Pay", subtitle: "A secure 1-click checkout", style: .revolutPay, frozen: false),
        .init(name: "New main", subtitle: "··5933, 09/31", style: .blue, frozen: false),
        .init(name: "Physical", subtitle: "··8631, 08/27", style: .pink, frozen: false),
        .init(name: "YouTube Premium", subtitle: "··3804, 05/27", style: .slate, frozen: false),
        .init(name: "Real Debrid", subtitle: "··8599, 12/29", style: .lime, frozen: false),
        .init(name: "Aws", subtitle: "··7056, 05/30", style: .slate, frozen: false),
        .init(name: "Guy", subtitle: "Card is frozen", style: .indigo, frozen: true),
        .init(name: "Tanatswa", subtitle: "Card is frozen", style: .dark, frozen: true),
        .init(name: "Ali", subtitle: "··6141, 10/31", style: .blue, frozen: false)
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
                HStack(alignment: .center, spacing: 1) {
                    Image("RevolutR")
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                        .foregroundStyle(.black)
                        .frame(height: 18)
                    Text("Pay")
                        .font(.aeonik(13, .regular))
                        .foregroundStyle(.black)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                .padding(.leading, 7)
            } else {
                if style != .disposable {
                    Text("R")
                        .font(.aeonik(11, .black))
                        .foregroundStyle(.white.opacity(0.92))
                        .padding(.top, 4)
                        .padding(.trailing, 6)
                }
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
                        Image("VisaMark")
                            .resizable()
                            .renderingMode(.template)
                            .scaledToFit()
                            .foregroundStyle(style == .lime ? Color.black : Color.white)
                            .frame(width: 20)
                    }
                }
                .padding(.trailing, 5)
                .padding(.bottom, 4)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
            }
        }
        .frame(width: 60, height: 40)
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
                VStack(alignment: .leading, spacing: 12) {
                    SheetCloseButton(action: onClose)
                    SheetTitle(text: "Wallet")

                    VStack(spacing: 0) {
                        ForEach(WalletCardItem.all) { item in
                            WalletRow(item: item)
                        }
                    }
                    .padding(.vertical, 2)
                    .background(
                        RoundedRectangle(cornerRadius: 28, style: .continuous)
                            .fill(Color.white.opacity(0.09))
                    )

                    ATMCard()

                    Color.clear.frame(height: 92)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)
                .padding(.top, 4)
            }

            Button {} label: {
                HStack(spacing: 8) {
                    AssetIcon(name: "icn_24_plus", size: 22)
                    Text("Add new")
                        .font(.aeonik(17, .medium))
                }
                .foregroundStyle(.black)
                .padding(.horizontal, 24)
                .frame(height: 52)
                .background(Capsule().fill(.white))
            }
            .buttonStyle(.plain)
            .frame(maxWidth: .infinity)
            .padding(.bottom, 12)
        }
    }
}

struct WalletRow: View {
    let item: WalletCardItem

    var body: some View {
        HStack(spacing: 16) {
            ZStack(alignment: .bottomTrailing) {
                Group {
                    if let art = item.art {
                        Image(art)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 62, height: 41)
                            .clipShape(RoundedRectangle(cornerRadius: 4, style: .continuous))
                    } else {
                        MiniCard(style: item.style)
                            .frame(width: 62, height: 41)
                    }
                }
                if item.frozen {
                    Image(systemName: "snowflake")
                        .font(.system(size: 9, weight: .black))
                        .foregroundStyle(.black)
                        .frame(width: 16, height: 16)
                        .background(Circle().fill(Color(hex: "FF6068")))
                        .offset(x: 2, y: 8)
                }
            }
            .frame(width: 62, height: 41)

            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.aeonik(17, .medium))
                    .foregroundStyle(.white)
                Text(item.subtitle)
                    .font(.aeonik(14, .regular))
                    .foregroundStyle(.white.opacity(0.6))
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 12)
        .frame(minHeight: 80)
    }
}

struct ATMCard: View {
    var body: some View {
        Image("WalletATM")
            .resizable()
            .scaledToFill()
            .frame(maxWidth: .infinity)
            .frame(height: 164)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}
