import SwiftUI

struct AnalyticsView: View {
    var onClose: () -> Void

    var body: some View {
        ZStack {
            SheetBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    SheetCloseButton(action: onClose)
                    SheetTitle(text: "Analytics")
                        .padding(.top, -4)

                    HStack {
                        FilterPill {
                            HStack(spacing: 6) {
                                Text("SA")
                                    .font(.aeonik(11, .bold))
                                    .foregroundStyle(.white.opacity(0.85))
                                    .frame(width: 22, height: 22)
                                    .background(Circle().fill(Color.white.opacity(0.16)))
                                Text("Personal")
                                    .font(.aeonik(15, .bold))
                                Image(systemName: "chevron.down")
                                    .font(.system(size: 10, weight: .bold))
                            }
                        }
                        Spacer()
                        FilterPill {
                            Text("This month")
                                .font(.aeonik(15, .bold))
                        }
                    }

                    SpentCard()
                    HStack(spacing: 14) {
                        IncomeCard()
                        NetCashflowCard()
                    }
                    HStack(spacing: 6) {
                        ForEach(0..<5, id: \.self) { i in
                            Circle()
                                .fill(i == 0 ? Color.white.opacity(0.9) : Color.white.opacity(0.22))
                                .frame(width: 6, height: 6)
                        }
                    }
                    .frame(maxWidth: .infinity)

                    TotalAssetsCard()
                    TripsCard()
                    Color.clear.frame(height: 30)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 18)
                .padding(.top, 8)
            }
        }
    }
}

struct FilterPill<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .foregroundStyle(.white)
            .padding(.horizontal, 14)
            .frame(height: 36)
            .background(Capsule().fill(Color.white.opacity(0.10)))
            .overlay(Capsule().stroke(Color.white.opacity(0.08), lineWidth: 1))
    }
}

struct Sparkline: View {
    let values: [CGFloat]
    var showMarker: Bool = true

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let pts = values.indices.map { i in
                CGPoint(
                    x: w * CGFloat(i) / CGFloat(max(values.count - 1, 1)),
                    y: h * (1 - values[i])
                )
            }

            ZStack {
                VStack(spacing: 0) {
                    ForEach(0..<4, id: \.self) { _ in
                        Rectangle().fill(Color.white.opacity(0.06)).frame(height: 1)
                        Spacer(minLength: 0)
                    }
                    Rectangle().fill(Color.white.opacity(0.06)).frame(height: 1)
                }

                Path { p in
                    guard let first = pts.first else { return }
                    p.move(to: first)
                    for pt in pts.dropFirst() { p.addLine(to: pt) }
                }
                .stroke(Color.white.opacity(0.85), style: StrokeStyle(lineWidth: 1.6, lineJoin: .round))

                if showMarker, let last = pts.last {
                    Circle()
                        .fill(.white)
                        .frame(width: 7, height: 7)
                        .position(last)
                }
            }
        }
    }
}

struct SpentCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Spent")
                .font(.aeonik(15))
                .foregroundStyle(.white.opacity(0.6))
            Text("£614")
                .font(.aeonik(30, .black))
                .foregroundStyle(.white)
                .padding(.top, 2)
            HStack(spacing: 4) {
                Image(systemName: "arrowtriangle.down.fill")
                    .font(.system(size: 10))
                Text("£545")
                    .font(.aeonik(14, .bold))
            }
            .foregroundStyle(Color(hex: "45D6A4"))
            .padding(.top, 2)

            Sparkline(values: [0.08, 0.30, 0.28, 0.33, 0.36, 0.70, 0.72, 0.74, 0.86, 0.88, 0.98])
                .frame(height: 88)
                .padding(.top, 10)
                .padding(.leading, 74)

            VStack(alignment: .leading, spacing: 3) {
                breakdownRow("Transfers", "£541")
                breakdownRow("Investment", "£30")
                breakdownRow("Other", "£42")
            }
            .padding(.top, 12)
        }
        .padding(18)
        .panel()
    }

    private func breakdownRow(_ label: String, _ value: String) -> some View {
        HStack(spacing: 4) {
            Text(label)
                .foregroundStyle(.white.opacity(0.85))
            Text("· \(value)")
                .foregroundStyle(.white.opacity(0.55))
        }
        .font(.aeonik(14))
    }
}

struct IncomeCard: View {
    private let bars: [CGFloat] = [0.10, 0.22, 0.16, 0.83, 0.28, 0.20, 0.34, 0.26, 0.30, 0.24]

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("Income")
                .font(.aeonik(14))
                .foregroundStyle(.white.opacity(0.6))
            Text("£187")
                .font(.aeonik(30, .black))
                .foregroundStyle(.white)
            HStack(spacing: 4) {
                Image(systemName: "arrowtriangle.down.fill")
                    .font(.system(size: 9))
                Text("£113")
                    .font(.aeonik(13, .bold))
            }
            .foregroundStyle(Color(hex: "FF5363"))

            HStack(alignment: .bottom, spacing: 3) {
                ForEach(Array(bars.enumerated()), id: \.offset) { _, v in
                    RoundedRectangle(cornerRadius: 1)
                        .fill(Color.white.opacity(0.85))
                        .frame(width: 3, height: 64 * v)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
            .padding(.top, 12)
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 136, alignment: .topLeading)
        .panel(radius: 22)
    }
}

struct NetCashflowCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("Net cashflow")
                .font(.aeonik(14))
                .foregroundStyle(.white.opacity(0.6))
            Text("−£428")
                .font(.aeonik(30, .black))
                .foregroundStyle(.white)

            HStack(alignment: .bottom, spacing: 12) {
                VStack(alignment: .leading, spacing: 3) {
                    legend(color: Color(hex: "45D6A4"), text: "£187", symbol: "plus")
                    legend(color: Color(hex: "FF5363"), text: "£614", symbol: "minus")
                }
                Spacer()
                HStack(alignment: .bottom, spacing: 8) {
                    RoundedRectangle(cornerRadius: 4).fill(Color(hex: "45D6A4")).frame(width: 26, height: 46)
                    RoundedRectangle(cornerRadius: 4).fill(Color(hex: "FF5363")).frame(width: 26, height: 96)
                }
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
            .padding(.top, 10)
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 136, alignment: .topLeading)
        .panel(radius: 22)
    }

    private func legend(color: Color, text: String, symbol: String) -> some View {
        HStack(spacing: 4) {
            Image(systemName: "\(symbol).circle.fill")
                .font(.system(size: 11))
                .foregroundStyle(color)
            Text(text)
                .font(.aeonik(13, .bold))
                .foregroundStyle(.white.opacity(0.85))
        }
    }
}

struct TotalAssetsCard: View {
    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Total assets")
                    .font(.aeonik(14))
                    .foregroundStyle(.white.opacity(0.6))
                Text("£731")
                    .font(.aeonik(24, .black))
                    .foregroundStyle(.white)

                Spacer(minLength: 26)

                legend(color: Color(hex: "5B8DEF"), label: "Cash · £718")
                legend(color: Color(hex: "F5822A"), label: "Savings · £12")
            }

            Spacer()

            ZStack {
                Circle()
                    .stroke(Color.white.opacity(0.07), lineWidth: 12)
                    .frame(width: 112, height: 112)
                Circle()
                    .trim(from: 0.02, to: 0.985)
                    .stroke(Color(hex: "5B8DEF"), style: StrokeStyle(lineWidth: 12, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .frame(width: 112, height: 112)
                Circle()
                    .trim(from: 0.0, to: 0.015)
                    .stroke(Color(hex: "F5822A"), style: StrokeStyle(lineWidth: 12, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .frame(width: 112, height: 112)
            }
        }
        .padding(18)
        .panel()
    }

    private func legend(color: Color, label: String) -> some View {
        HStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 2)
                .fill(color)
                .frame(width: 9, height: 9)
            Text(label)
                .font(.aeonik(14))
                .foregroundStyle(.white.opacity(0.85))
        }
    }
}

struct TripsCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Your trips")
                .font(.aeonik(14))
                .foregroundStyle(.white.opacity(0.6))
            ZStack {
                LinearGradient(
                    colors: [Color(hex: "23234A"), Color(hex: "1D1D3B")],
                    startPoint: .top, endPoint: .bottom
                )
                HStack(spacing: 0) {
                    ForEach(0..<7, id: \.self) { i in
                        Rectangle()
                            .fill(Color.white.opacity(0.03))
                            .frame(width: 1)
                            .padding(.leading, CGFloat(i * 30))
                            .rotationEffect(.degrees(-18))
                    }
                }
                .clipped()
                .allowsHitTesting(false)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 96)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .padding(16)
        .panel()
    }
}
