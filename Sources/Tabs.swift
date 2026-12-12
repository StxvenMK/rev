import SwiftUI

struct RootView: View {
    @State private var tab: Tab = DebugLaunch.tab

    var body: some View {
        ZStack(alignment: .bottom) {
            switch tab {
            case .home: HomeView()
            case .invest: InvestView()
            case .payments: PaymentsView()
            case .crypto: CryptoView()
            case .revPoints: RevPointsView()
            }

            TabBar(selected: $tab)
                .padding(.horizontal, 16)
                .padding(.bottom, 4)
        }
        .preferredColorScheme(.dark)
    }
}

struct ScreenScaffold<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        ZStack(alignment: .top) {
            BackgroundGradient()
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    content
                    Color.clear.frame(height: 104)
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
            }
        }
    }
}

struct CircleIconButton: View {
    let symbol: String
    var size: CGFloat = 44

    var body: some View {
        Circle()
            .fill(Theme.pill)
            .frame(width: size, height: size)
            .overlay(
                Group {
                    if symbol.hasPrefix("icn_") {
                        AssetIcon(name: symbol, size: size * 0.46)
                    } else {
                        Image(systemName: symbol)
                            .font(.system(size: size * 0.36, weight: .semibold))
                    }
                }
                .foregroundStyle(.white)
            )
    }
}

struct SectionLabel: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.aeonik(17, .bold))
            .foregroundStyle(.white)
            .padding(.top, 6)
    }
}

private struct InvestHolding: Identifiable {
    let id = UUID()
    let ticker: String
    let name: String
    let value: String
    let change: String
    let positive: Bool
    let color: Color
}

struct InvestView: View {
    @State private var selected: AssetDetail?

    private let holdings: [InvestHolding] = [
        .init(ticker: "VUSA", name: "Vanguard S&P 500", value: "£412.08", change: "+1.2%", positive: true, color: Color(hex: "2C6E49")),
        .init(ticker: "AAPL", name: "Apple", value: "£286.44", change: "+0.8%", positive: true, color: Color(hex: "4A4A52")),
        .init(ticker: "TSLA", name: "Tesla", value: "£198.12", change: "−2.1%", positive: false, color: Color(hex: "8E2F3A")),
        .init(ticker: "IWDG", name: "iShares Global", value: "£164.70", change: "+0.3%", positive: true, color: Color(hex: "2F4A7A")),
        .init(ticker: "BTC", name: "Bitcoin", value: "£142.98", change: "+3.6%", positive: true, color: Color(hex: "8A6420"))
    ]

    var body: some View {
        ScreenScaffold {
            HStack {
                Text("SA")
                    .font(.aeonik(15, .bold))
                    .foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .background(Circle().fill(Color.white.opacity(0.16)))
                Spacer()
                HStack(spacing: 10) {
                    CircleIconButton(symbol: "icn_24_bell")
                    CircleIconButton(symbol: "icn_24_more_ios")
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("Portfolio value")
                    .font(.aeonik(14))
                    .foregroundStyle(.white.opacity(0.6))
                Text("£1,204.32")
                    .font(.aeonik(30, .black))
                    .foregroundStyle(.white)
                HStack(spacing: 5) {
                    Image(systemName: "arrowtriangle.up.fill").font(.system(size: 9))
                    Text("£42.18 (3.6%) today")
                        .font(.aeonik(14, .bold))
                }
                .foregroundStyle(Color(hex: "1AC097"))
            }
            .padding(.top, 6)

            Sparkline(values: [0.20, 0.26, 0.22, 0.34, 0.30, 0.44, 0.40, 0.52, 0.48, 0.62, 0.70, 0.66, 0.82, 0.94])
                .frame(height: 96)

            HStack(spacing: 8) {
                ForEach(["Stocks", "Crypto", "Commodities", "ETFs"], id: \.self) { chip in
                    Text(chip)
                        .font(.aeonik(14, .bold))
                        .foregroundStyle(chip == "Stocks" ? .black : .white)
                        .padding(.horizontal, 14)
                        .frame(height: 34)
                        .background(Capsule().fill(chip == "Stocks" ? Color.white : Color.white.opacity(0.10)))
                }
            }

            SectionLabel(text: "Your investments")

            VStack(spacing: 0) {
                ForEach(Array(holdings.enumerated()), id: \.element.id) { index, item in
                    Button { selected = detail(for: item) } label: {
                        HoldingRow(item: item)
                    }
                    .buttonStyle(.plain)
                    if index < holdings.count - 1 {
                        Rectangle().fill(Color.white.opacity(0.05)).frame(height: 1).padding(.leading, 64)
                    }
                }
            }
            .padding(.vertical, 4)
            .cardStyle()

            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(LinearGradient(colors: [Color(hex: "22406B"), Color(hex: "16243D")], startPoint: .topLeading, endPoint: .bottomTrailing))
                VStack(alignment: .leading, spacing: 6) {
                    Text("Learn as you invest")
                        .font(.aeonik(18, .black))
                    Text("Bite-sized lessons on the basics, in the app")
                        .font(.aeonik(14))
                        .foregroundStyle(.white.opacity(0.72))
                }
                .padding(18)
            }
            .frame(height: 104)
        }
        .sheet(item: $selected) { asset in
            AssetDetailSheet(asset: asset) { selected = nil }
        }
    }

    private func detail(for item: InvestHolding) -> AssetDetail {
        AssetDetail(
            symbol: item.ticker,
            name: item.name,
            price: item.value,
            change: item.change,
            positive: item.positive,
            tint: item.color,
            eyebrow: "Your position",
            series: [0.22, 0.30, 0.26, 0.36, 0.32, 0.46, 0.42, 0.50, 0.48, 0.64, 0.72, 0.68, 0.84, 0.92],
            stats: [
                AssetStat(label: "Open", value: item.value),
                AssetStat(label: "Day high", value: "£418.20"),
                AssetStat(label: "Day low", value: "£402.61"),
                AssetStat(label: "Volume", value: "2.4M"),
                AssetStat(label: "Mkt cap", value: "£412.1B"),
                AssetStat(label: "Holdings", value: "1.24 units")
            ]
        )
    }
}

private struct HoldingRow: View {
    let item: InvestHolding

    var body: some View {
        HStack(spacing: 14) {
            Text(item.ticker)
                .font(.aeonik(10, .bold))
                .foregroundStyle(.white.opacity(0.9))
                .frame(width: 40, height: 40)
                .background(RoundedRectangle(cornerRadius: 11, style: .continuous).fill(item.color))

            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.aeonik(15, .bold))
                    .foregroundStyle(.white)
                Text(item.ticker)
                    .font(.aeonik(13))
                    .foregroundStyle(.white.opacity(0.55))
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 2) {
                Text(item.value)
                    .font(.aeonik(15, .bold))
                    .foregroundStyle(.white)
                Text(item.change)
                    .font(.aeonik(13, .bold))
                    .foregroundStyle(item.positive ? Color(hex: "1AC097") : Color(hex: "FF5363"))
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 11)
    }
}

private struct Coin: Identifiable {
    let id = UUID()
    let symbol: String
    let name: String
    let change: String
    let positive: Bool
    let color: Color
}

struct CryptoView: View {
    @State private var selected: AssetDetail?

    private let movers: [Coin] = [
        .init(symbol: "SOL", name: "Solana", change: "+8.2%", positive: true, color: Color(hex: "6B4BD6")),
        .init(symbol: "XRP", name: "XRP", change: "−3.1%", positive: false, color: Color(hex: "3A3A44")),
        .init(symbol: "DOGE", name: "Dogecoin", change: "+12.4%", positive: true, color: Color(hex: "8A7420")),
        .init(symbol: "ADA", name: "Cardano", change: "+1.9%", positive: true, color: Color(hex: "2C5C8A")),
        .init(symbol: "AVAX", name: "Avalanche", change: "−0.6%", positive: false, color: Color(hex: "8E2F3A"))
    ]

    var body: some View {
        ScreenScaffold {
            HStack {
                Text("Crypto")
                    .font(.aeonik(26, .black))
                    .foregroundStyle(.white)
                Spacer()
                HStack(spacing: 10) {
                    CircleIconButton(symbol: "icn_24_search")
                    CircleIconButton(symbol: "icn_24_plus")
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                Text("Your crypto")
                    .font(.aeonik(14))
                    .foregroundStyle(.white.opacity(0.6))
                Text("£312.44")
                    .font(.aeonik(26, .black))
                    .foregroundStyle(.white)
                Text("+£9.62 (3.2%) today")
                    .font(.aeonik(14, .bold))
                    .foregroundStyle(Color(hex: "1AC097"))
            }
            .padding(.top, 2)

            HStack(spacing: 12) {
                Button { selected = btc } label: {
                    CoinCard(symbol: "₿", name: "Bitcoin", price: "£8,432.10", change: "+2.4%", positive: true, tint: Color(hex: "C98A2E"), values: [0.2, 0.3, 0.26, 0.4, 0.36, 0.52, 0.6, 0.58, 0.74, 0.86])
                }
                .buttonStyle(.plain)
                Button { selected = eth } label: {
                    CoinCard(symbol: "Ξ", name: "Ethereum", price: "£2,210.55", change: "−1.2%", positive: false, tint: Color(hex: "6A6ACF"), values: [0.8, 0.72, 0.76, 0.64, 0.68, 0.54, 0.46, 0.5, 0.4, 0.34])
                }
                .buttonStyle(.plain)
            }

            SectionLabel(text: "Top movers")

            VStack(spacing: 0) {
                ForEach(Array(movers.enumerated()), id: \.element.id) { index, coin in
                    Button { selected = detail(for: coin) } label: {
                        HStack(spacing: 14) {
                            Text(coin.symbol.prefix(1))
                                .font(.aeonik(15, .black))
                                .foregroundStyle(.white)
                                .frame(width: 40, height: 40)
                                .background(Circle().fill(coin.color))
                            VStack(alignment: .leading, spacing: 2) {
                                Text(coin.name).font(.aeonik(15, .bold)).foregroundStyle(.white)
                                Text(coin.symbol).font(.aeonik(13)).foregroundStyle(.white.opacity(0.55))
                            }
                            Spacer()
                            Text(coin.change)
                                .font(.aeonik(14, .bold))
                                .foregroundStyle(coin.positive ? Color(hex: "1AC097") : Color(hex: "FF5363"))
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 11)
                    }
                    .buttonStyle(.plain)
                    if index < movers.count - 1 {
                        Rectangle().fill(Color.white.opacity(0.05)).frame(height: 1).padding(.leading, 68)
                    }
                }
            }
            .padding(.vertical, 4)
            .cardStyle()
        }
        .sheet(item: $selected) { asset in
            AssetDetailSheet(asset: asset) { selected = nil }
        }
    }

    private var btc: AssetDetail {
        AssetDetail(
            symbol: "BTC",
            name: "Bitcoin",
            price: "£8,432.10",
            change: "+2.4%",
            positive: true,
            tint: Color(hex: "C98A2E"),
            eyebrow: "Market price",
            series: [0.2, 0.3, 0.26, 0.4, 0.36, 0.52, 0.6, 0.58, 0.74, 0.86],
            stats: [
                AssetStat(label: "24h high", value: "£8,510.40"),
                AssetStat(label: "24h low", value: "£8,204.11"),
                AssetStat(label: "Volume", value: "£18.4B"),
                AssetStat(label: "Mkt cap", value: "£1.62T"),
                AssetStat(label: "Holdings", value: "0.0032 BTC"),
                AssetStat(label: "Value", value: "£142.98")
            ]
        )
    }

    private var eth: AssetDetail {
        AssetDetail(
            symbol: "ETH",
            name: "Ethereum",
            price: "£2,210.55",
            change: "−1.2%",
            positive: false,
            tint: Color(hex: "6A6ACF"),
            eyebrow: "Market price",
            series: [0.8, 0.72, 0.76, 0.64, 0.68, 0.54, 0.46, 0.5, 0.4, 0.34],
            stats: [
                AssetStat(label: "24h high", value: "£2,248.90"),
                AssetStat(label: "24h low", value: "£2,182.04"),
                AssetStat(label: "Volume", value: "£9.1B"),
                AssetStat(label: "Mkt cap", value: "£265.7B"),
                AssetStat(label: "Holdings", value: "0.0075 ETH"),
                AssetStat(label: "Value", value: "£169.46")
            ]
        )
    }

    private func detail(for coin: Coin) -> AssetDetail {
        AssetDetail(
            symbol: coin.symbol,
            name: coin.name,
            price: "£24.18",
            change: coin.change,
            positive: coin.positive,
            tint: coin.color,
            eyebrow: "Market price",
            series: [0.3, 0.36, 0.3, 0.44, 0.4, 0.5, 0.46, 0.6, 0.56, 0.7],
            stats: [
                AssetStat(label: "24h high", value: "£25.02"),
                AssetStat(label: "24h low", value: "£23.44"),
                AssetStat(label: "Volume", value: "£842M"),
                AssetStat(label: "Mkt cap", value: "£11.4B"),
                AssetStat(label: "Rank", value: "#6"),
                AssetStat(label: "Supply", value: "471M")
            ]
        )
    }
}

private struct CoinCard: View {
    let symbol: String
    let name: String
    let price: String
    let change: String
    let positive: Bool
    let tint: Color
    let values: [CGFloat]

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                Text(symbol)
                    .font(.aeonik(16, .black))
                    .foregroundStyle(.white)
                    .frame(width: 30, height: 30)
                    .background(Circle().fill(tint))
                Text(name).font(.aeonik(14, .bold)).foregroundStyle(.white)
                Spacer(minLength: 0)
            }
            Text(price)
                .font(.aeonik(19, .black))
                .foregroundStyle(.white)
            Text(change)
                .font(.aeonik(13, .bold))
                .foregroundStyle(positive ? Color(hex: "1AC097") : Color(hex: "FF5363"))
            Sparkline(values: values, showMarker: false)
                .frame(height: 44)
                .padding(.top, 2)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardStyle()
    }
}

struct PaymentsView: View {
    private let payees = ["SA", "EH", "CK", "ML", "AA"]

    var body: some View {
        ScreenScaffold {
            HStack {
                Text("Payments")
                    .font(.aeonik(26, .black))
                    .foregroundStyle(.white)
                Spacer()
                HStack(spacing: 10) {
                    CircleIconButton(symbol: "icn_24_scan_qr")
                    CircleIconButton(symbol: "icn_24_search")
                }
            }

            HStack(spacing: 0) {
                PaymentAction(symbol: "icn_24_arrow_send", label: "Send")
                PaymentAction(symbol: "icn_24_arrow_request", label: "Request")
                PaymentAction(symbol: "icn_24_arrow_split", label: "Split")
                PaymentAction(symbol: "icn_24_bank", label: "Bank")
            }
            .padding(.vertical, 16)
            .cardStyle()

            SectionLabel(text: "Payees")

            HStack(spacing: 18) {
                ForEach(payees, id: \.self) { p in
                    VStack(spacing: 6) {
                        Text(p)
                            .font(.aeonik(16, .bold))
                            .foregroundStyle(.white.opacity(0.9))
                            .frame(width: 52, height: 52)
                            .background(Circle().fill(Color.white.opacity(0.10)))
                        Text(p == "SA" ? "You" : p)
                            .font(.aeonik(12))
                            .foregroundStyle(.white.opacity(0.6))
                    }
                }
            }

            SectionLabel(text: "Recent")

            VStack(spacing: 0) {
                ForEach(Array(FeedItem.all.prefix(5).enumerated()), id: \.element.id) { index, item in
                    FeedRow(item: item)
                    if index < 4 {
                        Rectangle().fill(Color.white.opacity(0.05)).frame(height: 1).padding(.leading, 84)
                    }
                }
            }
            .padding(.vertical, 4)
            .cardStyle(cornerRadius: 22)
        }
    }
}

private struct PaymentAction: View {
    let symbol: String
    let label: String

    var body: some View {
        VStack(spacing: 8) {
            Group {
                if symbol.hasPrefix("icn_") {
                    AssetIcon(name: symbol, size: 22)
                } else {
                    Image(systemName: symbol).font(.system(size: 19, weight: .semibold))
                }
            }
            .foregroundStyle(.white)
            .frame(width: 52, height: 52)
            .background(Circle().fill(Color.white.opacity(0.10)))
            Text(label)
                .font(.aeonik(13, .medium))
                .foregroundStyle(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity)
    }
}

struct RevPointsView: View {
    private struct EarnRow {
        let symbol: String
        let title: String
        let points: String
    }

    private let earn: [EarnRow] = [
        .init(symbol: "person.2.fill", title: "Refer a friend", points: "+5,000"),
        .init(symbol: "calendar.badge.clock", title: "Get paid early", points: "+250"),
        .init(symbol: "airplane", title: "Use your card abroad", points: "+120"),
        .init(symbol: "gift.fill", title: "Complete a challenge", points: "+800")
    ]

    var body: some View {
        ScreenScaffold {
            HStack {
                Text("RevPoints")
                    .font(.aeonik(26, .black))
                    .foregroundStyle(.white)
                Spacer()
                CircleIconButton(symbol: "icn_24_globe")
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("Your points")
                    .font(.aeonik(14))
                    .foregroundStyle(.white.opacity(0.6))
                Text("12,480")
                    .font(.aeonik(28, .black))
                    .foregroundStyle(.white)
                Text("5,520 pts to the next tier")
                    .font(.aeonik(14, .bold))
                    .foregroundStyle(Color(hex: "F5C518"))

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(Color.white.opacity(0.10))
                        Capsule().fill(Color(hex: "F5C518")).frame(width: geo.size.width * 0.69)
                    }
                }
                .frame(height: 8)
                .padding(.top, 10)
            }
            .padding(18)
            .cardStyle()

            SectionLabel(text: "Ways to earn")

            VStack(spacing: 0) {
                ForEach(Array(earn.enumerated()), id: \.offset) { index, row in
                    HStack(spacing: 14) {
                        Image(systemName: row.symbol)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 40, height: 40)
                            .background(Circle().fill(Color.white.opacity(0.10)))
                        Text(row.title).font(.aeonik(15, .bold)).foregroundStyle(.white)
                        Spacer()
                        Text(row.points)
                            .font(.aeonik(14, .bold))
                            .foregroundStyle(Color(hex: "F5C518"))
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    if index < earn.count - 1 {
                        Rectangle().fill(Color.white.opacity(0.05)).frame(height: 1).padding(.leading, 68)
                    }
                }
            }
            .padding(.vertical, 4)
            .cardStyle()

            SectionLabel(text: "Redeem")

            HStack(spacing: 12) {
                RedeemTile(title: "Flights", tint: Color(hex: "213B63"))
                RedeemTile(title: "Stays", tint: Color(hex: "2B4B3A"))
                RedeemTile(title: "Perks", tint: Color(hex: "4A2F52"))
            }
        }
    }
}

private struct RedeemTile: View {
    let title: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(tint)
                .frame(height: 64)
            Text(title)
                .font(.aeonik(14, .bold))
                .foregroundStyle(.white)
                .padding(.top, 8)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
