import SwiftUI

struct FeedItem: Identifiable {
    let id = UUID()
    let initials: String
    let name: String
    let caption: String
    let trailing: String
    let badge: String?
    let badgeColor: Color
}

extension FeedItem {
    static let all: [FeedItem] = [
        .init(initials: "WI", name: "Wisdom I", caption: "You sent £16.99", trailing: "20:30", badge: "m.circle.fill", badgeColor: Color(hex: "1AC097")),
        .init(initials: "EH", name: "Ebony Harding", caption: "You sent £50", trailing: "Thu", badge: "xmark.circle.fill", badgeColor: Color(hex: "E9E9EF")),
        .init(initials: "SA", name: "Steven Aluko", caption: "You sent £5", trailing: "Mon", badge: "building.columns.circle.fill", badgeColor: Color(hex: "E9E9EF")),
        .init(initials: "SA", name: "Steven Aluko", caption: "You sent £5", trailing: "Mon", badge: "r.circle.fill", badgeColor: Color(hex: "E9E9EF")),
        .init(initials: "CK", name: "Cameron Knight", caption: "You sent £39.99", trailing: "27 Nov", badge: "r.circle.fill", badgeColor: Color(hex: "E9E9EF")),
        .init(initials: "AA", name: "Abde Ait", caption: "You sent €6", trailing: "4 Nov", badge: "building.columns.circle.fill", badgeColor: Color(hex: "E9E9EF")),
        .init(initials: "SA", name: "Steven Aluko", caption: "You sent £10", trailing: "9 Sep", badge: "s.circle.fill", badgeColor: Color(hex: "7B61FF")),
        .init(initials: "ML", name: "Miles Lovell-Allen", caption: "You sent £20", trailing: "7 Sep", badge: "m.circle.fill", badgeColor: Color(hex: "1AC097"))
    ]
}

struct TransactionsView: View {
    var onClose: () -> Void

    var body: some View {
        ZStack {
            SheetBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        SheetCloseButton(action: onClose)
                        Spacer()
                        Text("Transactions")
                            .font(.aeonik(17, .bold))
                            .foregroundStyle(.white)
                        Spacer()
                        Circle()
                            .fill(Color.white.opacity(0.12))
                            .frame(width: 44, height: 44)
                            .overlay(Image(systemName: "calendar").font(.system(size: 17, weight: .semibold)))
                            .foregroundStyle(.white)
                    }
                    .padding(.bottom, 4)

                    AbroadCard()

                    VStack(spacing: 0) {
                        ForEach(Array(FeedItem.all.enumerated()), id: \.element.id) { index, item in
                            FeedRow(item: item)
                            if index < FeedItem.all.count - 1 {
                                Rectangle()
                                    .fill(Color.white.opacity(0.04))
                                    .frame(height: 1)
                                    .padding(.leading, 84)
                            }
                        }
                    }
                    .padding(.vertical, 6)
                    .panel(radius: 24)

                    Color.clear.frame(height: 24)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 18)
                .padding(.top, 8)
            }
        }
    }
}

struct FeedRow: View {
    let item: FeedItem

    var body: some View {
        HStack(spacing: 16) {
            ZStack(alignment: .bottomTrailing) {
                Circle()
                    .fill(Color.white.opacity(0.10))
                    .frame(width: 52, height: 52)
                    .overlay(
                        Text(item.initials)
                            .font(.aeonik(17, .bold))
                            .foregroundStyle(.white.opacity(0.9))
                    )
                if let badge = item.badge {
                    Image(systemName: badge)
                        .font(.system(size: 13))
                        .foregroundStyle(badge == "r.circle.fill" ? Color.black : Color(hex: "1E1E33"))
                        .background(Circle().fill(item.badgeColor).frame(width: 19, height: 19))
                        .offset(x: 2, y: 2)
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(item.name)
                    .font(.aeonik(17, .bold))
                    .foregroundStyle(.white)
                Text(item.caption)
                    .font(.aeonik(14))
                    .foregroundStyle(.white.opacity(0.6))
            }

            Spacer(minLength: 8)

            Text(item.trailing)
                .font(.aeonik(14))
                .foregroundStyle(.white.opacity(0.55))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

struct AbroadCard: View {
    var dark: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Sending money abroad?")
                .font(.aeonik(18, .black))
                .foregroundStyle(Theme.foreground)
                .fixedSize(horizontal: false, vertical: true)
            Text("Fast and low-fee international payments are available")
                .font(.aeonik(14))
                .foregroundStyle(dark ? Theme.darkSecondary : .white.opacity(0.72))
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .padding(.trailing, 108)
        .background(alignment: .trailing) {
            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color(hex: "4A7FC4"), Color(hex: "16233F")],
                            center: .topLeading, startRadius: 2, endRadius: 90
                        )
                    )
                    .frame(width: 128, height: 128)
                Circle()
                    .stroke(Color(hex: "7FA8D9").opacity(0.5), lineWidth: 1)
                    .frame(width: 128, height: 128)
            }
            .clipShape(Circle())
            .offset(x: 46, y: -2)
        }
        .modifier(AbroadBackground(dark: dark))
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(alignment: .topTrailing) {
            Image(systemName: "xmark")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(dark ? Theme.darkSecondary : .white.opacity(0.55))
                .padding(12)
        }
    }
}

private struct AbroadBackground: ViewModifier {
    let dark: Bool

    func body(content: Content) -> some View {
        if dark {
            content.darkCardStyle()
        } else {
            content.panel(radius: 22)
        }
    }
}
