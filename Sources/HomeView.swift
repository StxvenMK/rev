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
                        GeometryReader { geo in
                            HStack(spacing: 12) {
                                PromoCard(
                                    title: "Refer a friend, earn £80",
                                    subtitle: "And £20 when they start saving. Until 3 January. T&Cs apply"
                                )
                                .frame(width: geo.size.width - 48)
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .fill(Theme.card)
                                    .frame(width: 60)
                            }
                        }
                        .frame(height: 118)
                        PageDots(count: 4, active: 0)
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

#Preview {
    HomeView()
        .preferredColorScheme(.dark)
}
