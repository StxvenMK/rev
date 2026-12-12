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

            TabBar(selected: $tab, dark: tab == .invest || tab == .payments || tab == .crypto)
                .padding(.horizontal, 16)
                .padding(.bottom, 4)
        }
        .preferredColorScheme(.dark)
    }
}

struct DarkScaffold<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        ZStack(alignment: .top) {
            Theme.darkPage.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    content
                    Color.clear.frame(height: 104)
                }
                .padding(.horizontal, 16)
                .padding(.top, 6)
            }
        }
    }
}

struct DarkTopBar: View {
    var trailing: [String] = []
    var onProfile: () -> Void = {}

    var body: some View {
        HStack(spacing: 10) {
            Button(action: onProfile) {
                Circle()
                    .fill(Theme.pill)
                    .frame(width: 40, height: 40)
                    .overlay(Text("SA").font(.aeonik(14, .bold)))
                    .overlay(alignment: .topTrailing) {
                        Circle()
                            .fill(Color(hex: "FF5449"))
                            .frame(width: 9, height: 9)
                            .offset(x: 1, y: 1)
                    }
            }
            .buttonStyle(.plain)

            HStack(spacing: 8) {
                AssetIcon(name: "icn_24_search", size: 18)
                    .foregroundStyle(Theme.darkSecondary)
                Text("Search")
                    .font(.aeonik(15))
                    .foregroundStyle(Theme.darkSecondary)
                Spacer()
            }
            .padding(.horizontal, 14)
            .frame(height: 40)
            .background(Capsule().fill(Color(hex: "1C1C1F")))
            .overlay(Capsule().stroke(Color.white.opacity(0.05), lineWidth: 1))

            ForEach(trailing, id: \.self) { symbol in
                Circle().fill(Theme.pill).frame(width: 40, height: 40)
                    .overlay {
                        if symbol.hasPrefix("icn_") {
                            AssetIcon(name: symbol, size: 19)
                        } else {
                            Image(systemName: symbol)
                                .font(.system(size: 16, weight: .semibold))
                        }
                    }
                    .foregroundStyle(.white)
            }
        }
        .foregroundStyle(.white)
        .padding(.bottom, 4)
    }
}

struct DarkSectionHeader: View {
    let text: String
    var chevron: Bool = true

    var body: some View {
        HStack(spacing: 5) {
            Text(text)
                .font(.aeonik(16, .bold))
                .foregroundStyle(Theme.darkSecondary)
            if chevron {
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Theme.darkSecondary)
            }
        }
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

private struct InvestHolding {
    let ticker: String
    let name: String
    let value: String
    let change: String
    let positive: Bool
    let color: Color
    let logo: String
}

struct InvestView: View {
    @State private var selected: AssetDetail?
    @State private var moverTab = 0

    private let recommended: [InvestHolding] = [
        .init(ticker: "MSFT", name: "Microsoft", value: "$534.41", change: "1.01%", positive: true, color: Color(hex: "1B4F8A"), logo: "microsoft"),
        .init(ticker: "NVDA", name: "NVIDIA", value: "$217.37", change: "1.51%", positive: true, color: Color(hex: "0B0B0B"), logo: "eye")
    ]

    private let hotStocks: [InvestHolding] = [
        .init(ticker: "AAPL", name: "Apple", value: "$246.10", change: "2.31%", positive: true, color: Color(hex: "4A4A52"), logo: "apple.logo"),
        .init(ticker: "TSLA", name: "Tesla", value: "$421.88", change: "1.12%", positive: true, color: Color(hex: "8E2F3A"), logo: "t"),
        .init(ticker: "AMZN", name: "Amazon", value: "$228.04", change: "0.84%", positive: true, color: Color(hex: "2C2C2E"), logo: "a")
    ]

    var body: some View {
        DarkScaffold {
            DarkTopBar(trailing: ["icn_24_bar_chart", "icn_24_globe"])

            commoditiesBanner
            recommendedCard
            watchlistCard
            productsCard
            topMoversCard
        }
        .sheet(item: $selected) { asset in
            AssetDetailSheet(asset: asset) { selected = nil }
        }
    }

    private var commoditiesBanner: some View {
        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Theme.darkCardRaised)
                .frame(width: 52, height: 52)
                .overlay(
                    Image(systemName: "square.stack.3d.up.fill")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.9))
                )

            VStack(alignment: .leading, spacing: 3) {
                Text("Commodities")
                    .font(.aeonik(17, .bold))
                    .foregroundStyle(Theme.foreground)
                Text("Trade Gold, Silver, and more. Not FCA regulated")
                    .font(.aeonik(14))
                    .foregroundStyle(Theme.darkSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 4)
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(Theme.darkSecondary)
        }
        .padding(14)
        .darkCardStyle()
    }

    private var recommendedCard: some View {
        VStack(spacing: 0) {
            DarkSectionHeader(text: "Recommended buys")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 6)

            ForEach(Array(recommended.enumerated()), id: \.offset) { index, item in
                Button { selected = detail(for: item) } label: {
                    RecommendedRow(item: item)
                }
                .buttonStyle(.plain)
                if index < recommended.count - 1 {
                    Rectangle().fill(Color.white.opacity(0.05)).frame(height: 1).padding(.leading, 68)
                }
            }

            Rectangle().fill(Color.white.opacity(0.05)).frame(height: 1)
            Text("See all")
                .font(.aeonik(17, .bold))
                .foregroundStyle(Theme.foreground)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
        }
        .darkCardStyle()
    }

    private var watchlistCard: some View {
        VStack(spacing: 0) {
            DarkSectionHeader(text: "Watchlist")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 10)

            HStack(spacing: 16) {
                Circle()
                    .fill(Theme.darkCardRaised)
                    .frame(width: 44, height: 44)
                    .overlay(
                        Image(systemName: "plus")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(Theme.foreground)
                    )
                Text("Add to watchlist")
                    .font(.aeonik(17, .bold))
                    .foregroundStyle(Theme.foreground)
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 18)
        }
        .darkCardStyle()
    }

    private var productsCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            DarkSectionHeader(text: "Products")
                .padding(.horizontal, 16)
                .padding(.top, 16)

            HStack(spacing: 12) {
                productTile(icon: "chart.line.uptrend.xyaxis", label: "Stocks")
                productTile(icon: "chart.pie.fill", label: "ETFs & ETPs")
                productTile(icon: "square.stack.3d.up.fill", label: "Commodities")
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
        }
        .darkCardStyle()
    }

    private func productTile(icon: String, label: String) -> some View {
        VStack(spacing: 10) {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Theme.darkCardRaised)
                .frame(height: 92)
                .overlay(
                    Image(systemName: icon)
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundStyle(.white)
                )
            Text(label)
                .font(.aeonik(14, .bold))
                .foregroundStyle(Theme.foreground)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
    }

    private var topMoversCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            DarkSectionHeader(text: "Today's top movers")
                .padding(.horizontal, 16)
                .padding(.top, 16)

            DarkSegmented(labels: ["Top gainers", "Top losers"], selected: $moverTab)
                .padding(.horizontal, 16)

            VStack(spacing: 0) {
                ForEach(Array(hotStocks.enumerated()), id: \.offset) { index, item in
                    RecommendedRow(item: item)
                    if index < hotStocks.count - 1 {
                        Rectangle().fill(Color.white.opacity(0.05)).frame(height: 1).padding(.leading, 68)
                    }
                }
            }
            .padding(.bottom, 6)
        }
        .darkCardStyle()
    }

    private func detail(for item: InvestHolding) -> AssetDetail {
        AssetDetail(
            symbol: item.ticker,
            name: item.name,
            price: item.value,
            change: item.change,
            positive: item.positive,
            tint: item.color,
            eyebrow: "Market price",
            series: [0.22, 0.30, 0.26, 0.36, 0.32, 0.46, 0.42, 0.50, 0.48, 0.64, 0.72, 0.68, 0.84, 0.92],
            stats: [
                AssetStat(label: "Open", value: item.value),
                AssetStat(label: "Day high", value: "$552.10"),
                AssetStat(label: "Day low", value: "$528.62"),
                AssetStat(label: "Volume", value: "24.1M"),
                AssetStat(label: "Mkt cap", value: "$3.97T"),
                AssetStat(label: "Holdings", value: "1.24 units")
            ]
        )
    }
}

private struct RecommendedRow: View {
    let item: InvestHolding

    var body: some View {
        HStack(spacing: 14) {
            LogoBadge(logo: item.logo, ticker: item.ticker, color: item.color)
                .frame(width: 38, height: 38)

            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.aeonik(17, .bold))
                    .foregroundStyle(Theme.foreground)
                Text(item.ticker == "MSFT" || item.ticker == "NVDA"
                     ? "\(item.change) expected return"
                     : item.ticker)
                    .font(.aeonik(14))
                    .foregroundStyle(Theme.darkSecondary)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 2) {
                Text(item.value)
                    .font(.aeonik(17, .bold))
                    .foregroundStyle(Theme.foreground)
                HStack(spacing: 4) {
                    Image(systemName: "arrowtriangle.up.fill")
                        .font(.system(size: 8))
                    Text(item.change)
                }
                .font(.aeonik(13, .bold))
                .foregroundStyle(item.positive ? Theme.positive : Theme.negative)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}

struct LogoBadge: View {
    let logo: String
    let ticker: String
    let color: Color

    var body: some View {
        ZStack {
            switch logo {
            case "microsoft":
                Circle().fill(Color(hex: "111111"))
                VStack(spacing: 2) {
                    HStack(spacing: 2) {
                        Rectangle().fill(Color(hex: "F25022")).frame(width: 7, height: 7)
                        Rectangle().fill(Color(hex: "7FBA00")).frame(width: 7, height: 7)
                    }
                    HStack(spacing: 2) {
                        Rectangle().fill(Color(hex: "00A4EF")).frame(width: 7, height: 7)
                        Rectangle().fill(Color(hex: "FFB900")).frame(width: 7, height: 7)
                    }
                }
            case "eye":
                Circle().fill(Color(hex: "0B0B0B"))
                Circle().stroke(Color(hex: "76B900"), lineWidth: 1.5)
                Image(systemName: "eye.fill")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(Color(hex: "76B900"))
            case "apple.logo":
                Circle().fill(color)
                Image(systemName: "apple.logo")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.white)
            default:
                Circle().fill(color)
                Text(String(ticker.prefix(1)))
                    .font(.aeonik(15, .black))
                    .foregroundStyle(.white)
            }
        }
    }
}

struct DarkSegmented: View {
    let labels: [String]
    @Binding var selected: Int

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(labels.enumerated()), id: \.offset) { index, label in
                Button {
                    withAnimation(.easeInOut(duration: 0.15)) { selected = index }
                } label: {
                    Text(label)
                        .font(.aeonik(15, .bold))
                        .foregroundStyle(selected == index ? Theme.foreground : Theme.darkSecondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 36)
                        .background {
                            if selected == index {
                                Capsule().fill(Color.white.opacity(0.16))
                            }
                        }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(3)
        .background(Capsule().fill(Color.white.opacity(0.07)))
    }
}

private struct CryptoMover {
    let ticker: String
    let change: String
    let positive: Bool
    let color: Color
    var light: Bool = false
}

struct CryptoView: View {
    @State private var selected: AssetDetail?
    @State private var moverTab = 0

    private let movers: [CryptoMover] = [
        .init(ticker: "PONKE", change: "64.02%", positive: true, color: Color(hex: "E8A33D")),
        .init(ticker: "CAP", change: "27.61%", positive: true, color: Color(hex: "C9E647")),
        .init(ticker: "BABY", change: "18.54%", positive: true, color: Color(hex: "E7EAD9"), light: true),
        .init(ticker: "MYX", change: "17.80%", positive: true, color: Color(hex: "EFEFEF"), light: true),
        .init(ticker: "ZKC", change: "16.68%", positive: true, color: Color(hex: "F2F2ED"), light: true),
        .init(ticker: "COMP", change: "12.99%", positive: true, color: Color(hex: "E9F4EC"), light: true),
        .init(ticker: "SENT", change: "10.77%", positive: true, color: Color(hex: "F5DCE1"), light: true),
        .init(ticker: "L3", change: "9.73%", positive: true, color: Color(hex: "101010"))
    ]

    var body: some View {
        DarkScaffold {
            DarkTopBar(trailing: ["icn_24_bar_chart", "icn_24_credit_card"])

            riskCard

            HStack(spacing: 12) {
                Button { selected = btc } label: {
                    CryptoAssetCard(ticker: "BTC", price: "£36,173", change: "0.42%", positive: false,
                                    tint: Color(hex: "F7931A"), series: [0.42, 0.66, 0.40, 0.58, 0.48, 0.62, 0.36, 0.55, 0.50, 0.44, 0.60, 0.52, 0.46])
                }
                .buttonStyle(.plain)
                Button { selected = eth } label: {
                    CryptoAssetCard(ticker: "ETH", price: "£1,117.87", change: "0.33%", positive: false,
                                    tint: Color(hex: "627EEA"), series: [0.40, 0.64, 0.62, 0.45, 0.60, 0.52, 0.68, 0.44, 0.58, 0.36, 0.50, 0.54, 0.48])
                }
                .buttonStyle(.plain)
            }

            topMoversCard
            featuresCard
        }
        .sheet(item: $selected) { asset in
            AssetDetailSheet(asset: asset) { selected = nil }
        }
    }

    private var riskCard: some View {
        VStack(spacing: 0) {
            VStack(spacing: 2) {
                Text("Don't invest unless you're prepared to lose all the money you invest. This is a high-risk investment and you should not expect to be protected if something goes wrong.")
                    .font(.aeonik(15))
                    .foregroundStyle(Theme.foreground)
                    .multilineTextAlignment(.center)
                Text("Take 2 mins to learn more")
                    .font(.aeonik(15))
                    .foregroundStyle(Theme.foreground)
                    .underline()
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 14)
            .padding(.top, 18)
            .padding(.bottom, 16)

            Rectangle().fill(Color.white.opacity(0.05)).frame(height: 1)
            Text("See all")
                .font(.aeonik(17, .bold))
                .foregroundStyle(Theme.foreground)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
        }
        .darkCardStyle()
    }

    private var topMoversCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            DarkSectionHeader(text: "Top movers")
                .padding(.horizontal, 16)
                .padding(.top, 16)

            DarkSegmented(labels: ["Top gainers", "Top losers"], selected: $moverTab)
                .padding(.horizontal, 16)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 20) {
                ForEach(Array(movers.enumerated()), id: \.offset) { _, mover in
                    Button { selected = detail(for: mover) } label: {
                        VStack(spacing: 7) {
                            Circle()
                                .fill(mover.color)
                                .frame(width: 52, height: 52)
                                .overlay(
                                    Text(String(mover.ticker.prefix(1)))
                                        .font(.aeonik(19, .black))
                                        .foregroundStyle(mover.light ? .black : .white)
                                )
                            Text(mover.ticker)
                                .font(.aeonik(13, .bold))
                                .foregroundStyle(Theme.foreground)
                            HStack(spacing: 3) {
                                Image(systemName: "arrowtriangle.up.fill").font(.system(size: 7))
                                Text(mover.change)
                            }
                            .font(.aeonik(12, .bold))
                            .foregroundStyle(mover.positive ? Theme.positive : Theme.negative)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 18)
        }
        .darkCardStyle()
    }

    private var featuresCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            DarkSectionHeader(text: "Features", chevron: false)
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 8)

            featureRow(icon: "arrow.left.arrow.right", title: "Exchange")
            featureRow(icon: "calendar.badge.clock", title: "Recurring buys")
            featureRow(icon: "graduationcap.fill", title: "Learn about crypto")
        }
        .padding(.bottom, 10)
        .darkCardStyle()
    }

    private func featureRow(icon: String, title: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 40, height: 40)
                .background(Circle().fill(Theme.darkCardRaised))
            Text(title)
                .font(.aeonik(17, .bold))
                .foregroundStyle(Theme.foreground)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(Theme.darkSecondary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 6)
    }

    private var btc: AssetDetail {
        AssetDetail(
            symbol: "BTC",
            name: "Bitcoin",
            price: "£36,173",
            change: "0.42%",
            positive: false,
            tint: Color(hex: "F7931A"),
            eyebrow: "Market price",
            series: [0.42, 0.66, 0.40, 0.58, 0.48, 0.62, 0.36, 0.55, 0.50, 0.44, 0.60, 0.52, 0.46],
            stats: [
                AssetStat(label: "24h high", value: "£36,510.40"),
                AssetStat(label: "24h low", value: "£35,204.11"),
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
            price: "£1,117.87",
            change: "0.33%",
            positive: false,
            tint: Color(hex: "627EEA"),
            eyebrow: "Market price",
            series: [0.40, 0.64, 0.62, 0.45, 0.60, 0.52, 0.68, 0.44, 0.58, 0.36, 0.50, 0.54, 0.48],
            stats: [
                AssetStat(label: "24h high", value: "£1,148.90"),
                AssetStat(label: "24h low", value: "£1,082.04"),
                AssetStat(label: "Volume", value: "£9.1B"),
                AssetStat(label: "Mkt cap", value: "£265.7B"),
                AssetStat(label: "Holdings", value: "0.0075 ETH"),
                AssetStat(label: "Value", value: "£169.46")
            ]
        )
    }

    private func detail(for mover: CryptoMover) -> AssetDetail {
        AssetDetail(
            symbol: mover.ticker,
            name: mover.ticker,
            price: "£24.18",
            change: mover.change,
            positive: mover.positive,
            tint: mover.color,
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

private struct CryptoAssetCard: View {
    let ticker: String
    let price: String
    let change: String
    let positive: Bool
    let tint: Color
    let series: [CGFloat]

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text(ticker)
                    .font(.aeonik(15))
                    .foregroundStyle(Theme.darkSecondary)
                Spacer()
                Circle()
                    .fill(tint)
                    .frame(width: 26, height: 26)
                    .overlay(
                        Text(String(ticker.prefix(1)))
                            .font(.aeonik(13, .black))
                            .foregroundStyle(.white)
                    )
            }
            Text(price)
                .font(.aeonik(23, .black))
                .foregroundStyle(Theme.foreground)
            HStack(spacing: 4) {
                Image(systemName: "arrowtriangle.down.fill")
                    .font(.system(size: 9))
                Text(change)
            }
            .font(.aeonik(14, .bold))
            .foregroundStyle(positive ? Theme.positive : Theme.negative)

            AreaSparkline(values: series, tint: positive ? Theme.positive : Color(hex: "FF5C77"))
                .frame(height: 82)
                .padding(.top, 6)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .darkCardStyle(cornerRadius: 22)
    }
}

struct AreaSparkline: View {
    let values: [CGFloat]
    let tint: Color

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let pts = values.indices.map { i in
                CGPoint(x: w * CGFloat(i) / CGFloat(max(values.count - 1, 1)),
                        y: h * (1 - values[i]))
            }

            ZStack {
                Path { p in
                    guard let first = pts.first else { return }
                    p.move(to: CGPoint(x: first.x, y: h))
                    p.addLine(to: first)
                    for pt in pts.dropFirst() { p.addLine(to: pt) }
                    p.addLine(to: CGPoint(x: w, y: h))
                    p.closeSubpath()
                }
                .fill(
                    LinearGradient(colors: [tint.opacity(0.34), tint.opacity(0.0)],
                                   startPoint: .top, endPoint: .bottom)
                )

                Path { p in
                    guard let first = pts.first else { return }
                    p.move(to: first)
                    for pt in pts.dropFirst() { p.addLine(to: pt) }
                }
                .stroke(tint, style: StrokeStyle(lineWidth: 1.8, lineJoin: .round))

                Path { p in
                    p.move(to: CGPoint(x: 0, y: h * 0.34))
                    p.addLine(to: CGPoint(x: w, y: h * 0.34))
                }
                .stroke(Theme.darkSecondary.opacity(0.55),
                        style: StrokeStyle(lineWidth: 1, dash: [1, 4]))
            }
        }
    }
}

struct PaymentsView: View {
    var body: some View {
        DarkScaffold {
            paymentsTopBar

            GeometryReader { geo in
                HStack(spacing: 12) {
                    AbroadCard(dark: true)
                        .frame(width: geo.size.width - 84)
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(Theme.darkCard)
                        .frame(width: 64)
                }
            }
            .frame(height: 132)

            PageDots(count: 2, active: 0)
                .frame(maxWidth: .infinity)

            VStack(spacing: 0) {
                ForEach(Array(FeedItem.all.enumerated()), id: \.element.id) { index, item in
                    FeedRow(item: item)
                    if index < FeedItem.all.count - 1 {
                        Rectangle().fill(Color.white.opacity(0.04)).frame(height: 1).padding(.leading, 84)
                    }
                }
            }
            .padding(.vertical, 6)
            .darkCardStyle()
        }
    }

    private var paymentsTopBar: some View {
        HStack(spacing: 10) {
            Circle().fill(Theme.pill).frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: "camera")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(.white)
                )

            HStack(spacing: 8) {
                AssetIcon(name: "icn_24_search", size: 18)
                    .foregroundStyle(Theme.darkSecondary)
                Text("Search")
                    .font(.aeonik(15))
                    .foregroundStyle(Theme.darkSecondary)
                Spacer()
            }
            .padding(.horizontal, 14)
            .frame(height: 40)
            .background(Capsule().fill(Color(hex: "1C1C1F")))
            .overlay(Capsule().stroke(Color.white.opacity(0.05), lineWidth: 1))

            ForEach(["calendar", "plus"], id: \.self) { symbol in
                Circle().fill(Theme.pill).frame(width: 40, height: 40)
                    .overlay(
                        Image(systemName: symbol)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                    )
            }
        }
        .padding(.bottom, 4)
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
