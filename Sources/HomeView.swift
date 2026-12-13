import SwiftUI

struct HomeView: View {
    private let account = MockData.account
    private let transactions = MockData.transactions
    @State private var overlay: Overlay? = DebugLaunch.overlay

    var body: some View {
        ZStack(alignment: .bottom) {
            BackgroundGradient()

            VStack(spacing: 0) {
                TopBar(
                    onAnalytics: { overlay = .analytics },
                    onWallet: { overlay = .wallet },
                    onProfile: { overlay = .profile }
                )

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        balanceSection
                        ActionRow()
                            .padding(.top, 18)
                        PromoDeck()
                        TransactionCard(transactions: transactions) {
                            overlay = .transactions
                        }
                        Color.clear.frame(height: 100)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                }
            }
        }
        .fullScreenCover(item: $overlay) { screen in
            switch screen {
            case .wallet:
                WalletView { overlay = nil }
            case .analytics:
                AnalyticsView { overlay = nil }
            case .profile:
                ProfileView { overlay = nil }
            case .transactions:
                TransactionsView { overlay = nil }
            }
        }
    }

    private var balanceSection: some View {
        VStack(spacing: 12) {
            Text("\(account.name) · \(account.currency)")
                .font(.aeonik(15))
                .foregroundStyle(Theme.secondaryText)

            BalanceText(amount: account.balance)

            HStack(spacing: 6) {
                Image(systemName: "building.columns")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.secondaryText)
                Text(account.iban)
                    .font(.aeonik(14))
                    .foregroundStyle(Theme.secondaryText)
            }

            Button { overlay = .wallet } label: {
                Text("Accounts")
                    .font(.aeonik(15, .bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 9)
                    .background(Capsule().fill(Theme.pill))
            }
            .buttonStyle(.plain)
            .padding(.top, 26)
        }
        .padding(.top, 30)
    }
}

struct PromoDeck: View {
    @State private var page = 0

    private let promos: [(title: String, subtitle: String, art: String?, symbol: String?, tint: [String])] = [
        ("Refer a friend, earn £80",
         "And £20 when they start saving. Until 3 January. T&Cs apply",
         "PromoArt", nil, ["565674", "2B2B4A"]),
        ("Get up to 65% off Stays",
         "If you book by 31/12/2026 and travel before 31/12/2026. T&Cs apply",
         nil, "suitcase.rolling", ["86868F", "43434C"]),
        ("Your Premium free trial",
         "Upgrade by 14/12/2026 for 2 months of free Premium. T&Cs apply",
         nil, "creditcard", ["6F7A63", "333A2F"]),
        ("Pay friends, fast",
         "Transfer money as easily as sending a text. T&Cs apply.",
         nil, "message", ["3A3A66", "17172B"])
    ]

    var body: some View {
        VStack(spacing: 12) {
            TabView(selection: $page) {
                ForEach(Array(promos.enumerated()), id: \.offset) { offset, promo in
                    PromoCard(
                        title: promo.title,
                        subtitle: promo.subtitle,
                        art: promo.art,
                        symbol: promo.symbol,
                        symbolTint: promo.tint
                    )
                    .padding(.horizontal, 18)
                    .tag(offset)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 134)

            PageDots(count: promos.count, active: page)
        }
    }
}

#Preview {
    HomeView()
        .preferredColorScheme(.dark)
}
