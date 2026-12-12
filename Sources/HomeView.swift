import SwiftUI

struct HomeView: View {
    private let account = MockData.account
    private let transactions = MockData.transactions

    var body: some View {
        ZStack(alignment: .bottom) {
            BackgroundGradient()

            VStack(spacing: 0) {
                TopBar()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        balanceSection
                        ActionRow()
                            .padding(.top, 18)
                        PromoCard(
                            title: "Refer a friend, earn £80",
                            subtitle: "And £20 when they start saving. Until 3 January. T&Cs apply"
                        )
                        PageDots(count: 4, active: 0)
                        TransactionCard(transactions: transactions)
                        Color.clear.frame(height: 120)
                    }
                    .padding(.horizontal, 16)
                }
            }

            TabBar()
                .padding(.horizontal, 16)
                .padding(.bottom, 4)
        }
    }

    private var balanceSection: some View {
        VStack(spacing: 12) {
            Text("\(account.name) · \(account.currency)")
                .font(.system(size: 15))
                .foregroundStyle(Theme.secondaryText)

            BalanceText(amount: account.balance)

            HStack(spacing: 6) {
                Image(systemName: "building.columns")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.secondaryText)
                Text(account.iban)
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.secondaryText)
            }

            Button {} label: {
                Text("Accounts")
                    .font(.system(size: 15, weight: .semibold))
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
