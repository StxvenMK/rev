import SwiftUI

struct AssetStat: Identifiable {
    let id = UUID()
    let label: String
    let value: String
}

struct AssetDetail: Identifiable {
    let id = UUID()
    let symbol: String
    let name: String
    let price: String
    let change: String
    let positive: Bool
    let tint: Color
    let eyebrow: String
    let series: [CGFloat]
    let stats: [AssetStat]
}

struct AssetDetailSheet: View {
    let asset: AssetDetail
    var onClose: () -> Void
    @State private var range = 0

    private let ranges = ["1D", "1W", "1M", "1Y", "All"]

    var body: some View {
        ZStack {
            SheetBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    HStack {
                        HStack(spacing: 12) {
                            Text(String(asset.symbol.prefix(1)))
                                .font(.aeonik(20, .black))
                                .foregroundStyle(.white)
                                .frame(width: 46, height: 46)
                                .background(Circle().fill(asset.tint))
                            VStack(alignment: .leading, spacing: 1) {
                                Text(asset.name)
                                    .font(.aeonik(17, .bold))
                                    .foregroundStyle(.white)
                                Text(asset.symbol)
                                    .font(.aeonik(13))
                                    .foregroundStyle(.white.opacity(0.55))
                            }
                        }
                        Spacer()
                        SheetCloseButton(action: onClose)
                    }
                    .padding(.top, 4)

                    VStack(alignment: .leading, spacing: 4) {
                        Text(asset.eyebrow)
                            .font(.aeonik(13))
                            .foregroundStyle(.white.opacity(0.55))
                        Text(asset.price)
                            .font(.aeonik(30, .black))
                            .foregroundStyle(.white)
                        HStack(spacing: 5) {
                            Image(systemName: asset.positive ? "arrowtriangle.up.fill" : "arrowtriangle.down.fill")
                                .font(.system(size: 9))
                            Text(asset.change)
                                .font(.aeonik(15, .bold))
                        }
                        .foregroundStyle(asset.positive ? Color(hex: "1AC097") : Color(hex: "FF5363"))
                    }

                    Sparkline(values: asset.series)
                        .frame(height: 150)
                        .padding(.top, 4)

                    HStack(spacing: 6) {
                        ForEach(ranges.indices, id: \.self) { i in
                            Button { range = i } label: {
                                Text(ranges[i])
                                    .font(.aeonik(14, .bold))
                                    .foregroundStyle(range == i ? .black : .white.opacity(0.7))
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 34)
                                    .background(Capsule().fill(range == i ? Color.white : Color.white.opacity(0.08)))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                        ForEach(asset.stats) { stat in
                            VStack(alignment: .leading, spacing: 3) {
                                Text(stat.label)
                                    .font(.aeonik(13))
                                    .foregroundStyle(.white.opacity(0.55))
                                Text(stat.value)
                                    .font(.aeonik(16, .bold))
                                    .foregroundStyle(.white)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(14)
                            .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Color.white.opacity(0.07)))
                        }
                    }

                    HStack(spacing: 12) {
                        Text("Sell")
                            .font(.aeonik(17, .bold))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Color.white.opacity(0.12)))
                        Text("Buy")
                            .font(.aeonik(17, .bold))
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(.white))
                    }
                    .padding(.top, 4)
                    .padding(.bottom, 20)
                }
                .padding(.horizontal, 20)
            }
        }
    }
}
