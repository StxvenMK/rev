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

struct TopBar: View {
    var onAnalytics: () -> Void = {}
    var onWallet: () -> Void = {}
    var onProfile: () -> Void = {}

    var body: some View {
        HStack(spacing: 10) {
            Button(action: onProfile) {
                Circle()
                    .fill(Theme.pill)
                    .frame(width: 44, height: 44)
                    .overlay(Text("SA").font(.aeonik(15, .bold)))
                    .overlay(alignment: .topTrailing) {
                        Circle()
                            .fill(Color(hex: "FF5449"))
                            .frame(width: 9, height: 9)
                            .offset(x: 1, y: 1)
                    }
            }
            .buttonStyle(.plain)

            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(Theme.secondaryText)
                Text("Search")
                    .foregroundStyle(Theme.secondaryText)
                Spacer()
            }
            .font(.aeonik(16))
            .padding(.horizontal, 14)
            .frame(height: 44)
            .background(Capsule().fill(Theme.pill))
            .overlay(Capsule().stroke(Color.white.opacity(0.06), lineWidth: 1))

            Button(action: onAnalytics) {
                Circle().fill(Theme.pill).frame(width: 44, height: 44)
                    .overlay(Image(systemName: "chart.bar.fill").font(.system(size: 16, weight: .semibold)))
            }
            .buttonStyle(.plain)
            Button(action: onWallet) {
                Circle().fill(Theme.pill).frame(width: 44, height: 44)
                    .overlay(Image(systemName: "creditcard.fill").font(.system(size: 16, weight: .semibold)))
            }
            .buttonStyle(.plain)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 16)
        .padding(.top, 4)
        .padding(.bottom, 8)
    }
}

struct BalanceText: View {
    let amount: Double

    private var pounds: Int { Int(amount) }
    private var pence: Int { Int(((amount - Double(pounds)) * 100).rounded()) }

    var body: some View {
        HStack(alignment: .lastTextBaseline, spacing: 0) {
            Text("£\(groupedPounds(pounds))")
                .font(.aeonik(56, .bold))
            Text(".")
                .font(.aeonik(56, .bold))
            Text(String(format: "%02d", pence))
                .font(.aeonik(34, .bold))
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
                Image(systemName: icon)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
            }
            Text(label)
                .font(.aeonik(13))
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
            ActionButton(icon: "plus", label: "Add money")
            ActionButton(icon: "arrow.triangle.swap", label: "Move")
            ActionButton(icon: "building.columns", label: "Details")
            ActionButton(icon: "ellipsis", label: "More")
        }
    }
}

struct PromoCard: View {
    let title: String
    let subtitle: String

    var body: some View {
        ZStack(alignment: .trailing) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(title)
                        .font(.aeonik(17, .bold))
                        .foregroundStyle(.white)
                    Text(subtitle)
                        .font(.aeonik(13))
                        .foregroundStyle(Theme.secondaryText)
                }
                Spacer(minLength: 96)
            }
            .padding(16)

            CardArt()
                .frame(width: 128, height: 100)
                .offset(x: 30)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardStyle()
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(alignment: .topTrailing) {
            Image(systemName: "xmark")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(Theme.secondaryText)
                .padding(12)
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
                    .fill(index == active ? Color.white.opacity(0.9) : Color.white.opacity(0.25))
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
                    .frame(width: 46, height: 46)
                    .overlay(
                        Text(transaction.initials)
                            .font(.aeonik(15, .bold))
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
                    .font(.aeonik(12))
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
                if index < transactions.count - 1 {
                    Rectangle()
                        .fill(Color.white.opacity(0.05))
                        .frame(height: 1)
                        .padding(.leading, 76)
                }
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
        .cardStyle()
    }
}

enum Tab: String, CaseIterable {
    case home = "Home"
    case invest = "Invest"
    case payments = "Payments"
    case crypto = "Crypto"
    case revPoints = "RevPoints"

    var letter: String? {
        switch self {
        case .home: return "R"
        case .crypto: return "₿"
        default: return nil
        }
    }

    var symbol: String {
        switch self {
        case .invest: return "chart.bar.xaxis"
        case .payments: return "arrow.left.arrow.right"
        case .revPoints: return "hexagon"
        default: return ""
        }
    }
}

struct TabBar: View {
    @Binding var selected: Tab

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Tab.allCases, id: \.self) { tab in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) { selected = tab }
                } label: {
                    VStack(spacing: 4) {
                        tabIcon(tab)
                            .frame(height: 22)
                        Text(tab.rawValue)
                            .font(.aeonik(11, .medium))
                    }
                    .foregroundStyle(selected == tab ? Color.white : Theme.secondaryText)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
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
                .fill(Theme.tabBar)
                .overlay(Capsule().stroke(Color.white.opacity(0.06), lineWidth: 1))
        )
    }

    @ViewBuilder
    private func tabIcon(_ tab: Tab) -> some View {
        if let letter = tab.letter {
            Text(letter)
                .font(.aeonik(20, .black))
        } else {
            Image(systemName: tab.symbol)
                .font(.system(size: 18, weight: .semibold))
        }
    }
}
