import SwiftUI

struct BackgroundGradient: View {
    var body: some View {
        ZStack {
            LinearGradient(
                stops: [
                    .init(color: Color(hex: "504EC6"), location: 0.00),
                    .init(color: Color(hex: "2D2C8F"), location: 0.18),
                    .init(color: Color(hex: "1D1E5B"), location: 0.42),
                    .init(color: Color(hex: "1C1C40"), location: 0.75),
                    .init(color: Color(hex: "191936"), location: 1.00)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            RadialGradient(
                colors: [Color(hex: "5654CC").opacity(0.35), .clear],
                center: UnitPoint(x: 0.5, y: 0.12),
                startRadius: 0,
                endRadius: 300
            )
        }
        .ignoresSafeArea()
    }
}

struct AssetIcon: View {
    let name: String
    var size: CGFloat = 24

    var body: some View {
        Image(name)
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
    }
}

struct TopBar: View {
    var onAnalytics: () -> Void = {}
    var onWallet: () -> Void = {}
    var onProfile: () -> Void = {}

    var body: some View {
        HStack(spacing: 11) {
            Button(action: onProfile) {
                Circle()
                    .fill(Theme.pill)
                    .frame(width: 46, height: 46)
                    .overlay(Text("SA").font(.aeonik(15, .bold)))
                    .overlay(alignment: .topTrailing) {
                        Circle()
                            .fill(Color(hex: "FF5449"))
                            .frame(width: 9, height: 9)
                            .offset(x: 1, y: 1)
                    }
            }
            .buttonStyle(.plain)

            HStack(spacing: 9) {
                AssetIcon(name: "icn_24_search", size: 21)
                    .foregroundStyle(.white)
                Text("Search")
                    .foregroundStyle(.white)
                Spacer()
            }
            .font(.aeonik(16))
            .padding(.horizontal, 15)
            .frame(height: 48)
            .background(Capsule().fill(Theme.pill))
            .overlay(Capsule().stroke(Color.white.opacity(0.06), lineWidth: 1))

            Button(action: onAnalytics) {
                Circle().fill(Theme.pill).frame(width: 46, height: 46)
                    .overlay(AssetIcon(name: "icn_24_bar_chart", size: 22))
            }
            .buttonStyle(.plain)
            Button(action: onWallet) {
                Circle().fill(Theme.pill).frame(width: 46, height: 46)
                    .overlay(AssetIcon(name: "icn_24_card", size: 22))
            }
            .buttonStyle(.plain)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 14)
        .padding(.top, 6)
        .padding(.bottom, 10)
    }
}

struct BalanceText: View {
    let amount: Double

    private var pounds: Int { Int(amount) }
    private var pence: Int { Int(((amount - Double(pounds)) * 100).rounded()) }

    var body: some View {
        HStack(alignment: .lastTextBaseline, spacing: 0) {
            Text("£\(groupedPounds(pounds))")
                .font(.aeonik(40, .black))
            Text(".")
                .font(.aeonik(24, .black))
            Text(String(format: "%02d", pence))
                .font(.aeonik(24, .black))
        }
        .foregroundStyle(.white)
        .minimumScaleFactor(0.6)
        .lineLimit(1)
    }
}

struct ActionButton: View {
    let icon: String
    let label: String

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle().fill(Theme.pill).frame(width: 56, height: 56)
                AssetIcon(name: icon, size: 28)
                    .foregroundStyle(.white)
            }
            Text(label)
                .font(.aeonik(15))
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
    }
}

struct ActionRow: View {
    var body: some View {
        HStack(spacing: 8) {
            ActionButton(icon: "icn_24_plus", label: "Add money")
            ActionButton(icon: "icn_24_arrow_shuffle", label: "Move")
            ActionButton(icon: "icn_24_bank", label: "Details")
            ActionButton(icon: "icn_24_more_ios", label: "More")
        }
    }
}

struct PromoCard: View {
    let title: String
    let subtitle: String
    var art: String? = "PromoArt"
    var symbol: String? = nil
    var symbolTint: [String] = ["565674", "2B2B4A"]
    var closeOverlay = false

    var body: some View {
        ZStack(alignment: .trailing) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 5) {
                    Text(title)
                        .font(.aeonik(17, .bold))
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(subtitle)
                        .font(.aeonik(14))
                        .foregroundStyle(Theme.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.leading, 16)
                .padding(.trailing, 118)
                Spacer(minLength: 0)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 14)

            Group {
                if let art {
                    Image(art)
                        .resizable()
                        .scaledToFill()
                } else {
                    ZStack {
                        LinearGradient(colors: symbolTint.map { Color(hex: $0) },
                                       startPoint: .topLeading, endPoint: .bottomTrailing)
                        if let symbol {
                            Image(systemName: symbol)
                                .font(.system(size: 34, weight: .regular))
                                .foregroundStyle(.white.opacity(0.9))
                        }
                    }
                }
            }
            .frame(width: art == "PromoArt" ? 118 : 159, height: 118)
            .clipped()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 118)
        .background(RoundedRectangle(cornerRadius: 20, style: .continuous).fill(Theme.pill))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(alignment: .topTrailing) {
            if closeOverlay {
                Image(systemName: "xmark")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Color.white.opacity(0.6))
                    .padding(12)
            }
        }
    }
}

struct CardArt: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(LinearGradient(colors: [Color(hex: "D9D9DE"), Color(hex: "9A9AA6")],
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 66, height: 42)
                .rotationEffect(.degrees(10))
                .offset(x: 16, y: -4)

            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(LinearGradient(colors: [Color(hex: "26263F"), Color(hex: "3B3BE0")],
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 66, height: 42)
                .rotationEffect(.degrees(-6))
                .overlay(alignment: .topTrailing) {
                    Image("RevolutWordmark")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 26)
                        .foregroundStyle(.white.opacity(0.9))
                        .padding(6)
                }
                .offset(x: -6, y: 6)
        }
    }
}

struct PageDots: View {
    let count: Int
    let active: Int

    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<count, id: \.self) { index in
                Circle()
                    .fill(index == active ? Color.white.opacity(0.55) : Color.white.opacity(0.25))
                    .frame(width: 6, height: 6)
            }
        }
    }
}

struct TransactionRow: View {
    let transaction: Transaction

    var body: some View {
        HStack(spacing: 14) {
            ZStack(alignment: .bottomTrailing) {
                Circle()
                    .fill(transaction.avatarColor)
                    .frame(width: 42, height: 42)
                    .overlay(
                        Text(transaction.initials)
                            .font(.aeonik(14, .bold))
                            .foregroundStyle(.white)
                    )
                if let badge = transaction.badge {
                    Image(systemName: badge)
                        .font(.system(size: 9, weight: .black))
                        .foregroundStyle(.white)
                        .padding(5)
                        .background(Circle().fill(transaction.badgeColor))
                        .offset(x: 3, y: 3)
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(transaction.name)
                    .font(.aeonik(16, .bold))
                    .foregroundStyle(.white)
                Text(transaction.subtitle)
                    .font(.aeonik(13))
                    .foregroundStyle(Theme.secondaryText)
                    .lineLimit(1)
            }

            Spacer(minLength: 8)

            Text(transaction.amount)
                .font(.aeonik(16, .bold))
                .foregroundStyle(.white)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

struct TransactionCard: View {
    let transactions: [Transaction]
    var onSeeAll: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(transactions.enumerated()), id: \.element.id) { index, transaction in
                TransactionRow(transaction: transaction)
            }

            if let onSeeAll {
                Rectangle()
                    .fill(Color.white.opacity(0.05))
                    .frame(height: 1)
                Button(action: onSeeAll) {
                    Text("See all")
                        .font(.aeonik(16, .bold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 4)
        .background(RoundedRectangle(cornerRadius: 20, style: .continuous).fill(Theme.pill))
    }
}

struct UpcomingPaymentsCard: View {
    let payments: [UpcomingPayment]

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("\(payments.count) upcoming payments")
                    .font(.aeonik(15, .bold))
                    .foregroundStyle(.white)
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
            .padding(.bottom, 6)

            ForEach(payments) { payment in
                HStack(spacing: 14) {
                    RoundedRectangle(cornerRadius: 11, style: .continuous)
                        .fill(Color(hex: "FB7701"))
                        .frame(width: 40, height: 40)
                        .overlay(
                            Text("T")
                                .font(.aeonik(20, .black))
                                .foregroundStyle(.white)
                        )

                    VStack(alignment: .leading, spacing: 3) {
                        Text(payment.name)
                            .font(.aeonik(16, .bold))
                            .foregroundStyle(.white)
                        Text(payment.date)
                            .font(.aeonik(13))
                            .foregroundStyle(Theme.secondaryText)
                    }

                    Spacer(minLength: 8)

                    Text(payment.amount)
                        .font(.aeonik(16, .bold))
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
            }
        }
        .padding(.bottom, 8)
        .cardStyle()
    }
}

enum Tab: String, CaseIterable {
    case home = "Home"
    case invest = "Invest"
    case payments = "Payments"
    case crypto = "Crypto"
    case revPoints = "RevPoints"

    var asset: String {
        switch self {
        case .home: return "icn_24_home"
        case .invest: return "icn_24_invest"
        case .payments: return "icn_24_arrow_exchange_round"
        case .crypto: return "icn_24_bitcoin"
        case .revPoints: return "icn_24_revpoints"
        }
    }
}

struct TabBar: View {
    @Binding var selected: Tab
    var dark: Bool = false

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Tab.allCases, id: \.self) { tab in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) { selected = tab }
                } label: {
                    VStack(spacing: 4) {
                        tabIcon(tab)
                            .frame(height: 20)
                        Text(tab.rawValue)
                            .font(.aeonik(10, .medium))
                    }
                    .foregroundStyle(selected == tab ? Color.white : Theme.secondaryText)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background {
                        if selected == tab {
                            Capsule().fill(Color.white.opacity(0.14))
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(6)
        .background(
            Capsule()
                .fill(dark ? Theme.tabBarDark : Theme.tabBar)
                .overlay(Capsule().stroke(Color.white.opacity(0.06), lineWidth: 1))
        )
    }

    @ViewBuilder
    private func tabIcon(_ tab: Tab) -> some View {
        if tab == .home {
            Image("RevolutR")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(height: 19)
        } else {
            AssetIcon(name: tab.asset, size: 20)
        }
    }
}
