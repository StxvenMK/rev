import SwiftUI

struct Account {
    let name: String
    let currency: String
    let iban: String
    let balance: Double
}

struct Transaction: Identifiable {
    let id = UUID()
    let name: String
    let initials: String
    let subtitle: String
    let amount: String
    let avatarColor: Color
    let badge: String?
    let badgeColor: Color
}

struct UpcomingPayment: Identifiable {
    let id = UUID()
    let name: String
    let date: String
    let amount: String
}

enum MockData {
    // ===== THE FAKE MONEY — change this number to whatever you want =====
    static let balance: Double = 102988.50

    static let account = Account(
        name: "Personal",
        currency: "GBP",
        iban: "04-00-75 · 56346298",
        balance: balance
    )

    static let transactions: [Transaction] = [
        .init(name: "Wisdom I", initials: "WI", subtitle: "Today, 20:30 · Sent from Revolut",
              amount: "-£16.99", avatarColor: Color(hex: "2E2E3A"),
              badge: "arrow.up.right", badgeColor: Color(hex: "3B3BE0")),
        .init(name: "Supercell", initials: "SC", subtitle: "Today, 11:57 · -£0.01",
              amount: "-£11.99", avatarColor: Color(hex: "1E1E2A"),
              badge: nil, badgeColor: .clear),
        .init(name: "Uber", initials: "U", subtitle: "Yesterday, 16:05",
              amount: "-£4.86", avatarColor: Color(hex: "0A0A0A"),
              badge: nil, badgeColor: .clear),
        .init(name: "Ebony Harding", initials: "EH", subtitle: "Thu",
              amount: "-£50.00", avatarColor: Color(hex: "2E2E3A"),
              badge: nil, badgeColor: .clear),
        .init(name: "Cameron Knight", initials: "CK", subtitle: "27 Nov",
              amount: "-£39.99", avatarColor: Color(hex: "2E2E3A"),
              badge: nil, badgeColor: .clear),
        .init(name: "Abde Ait", initials: "AA", subtitle: "4 Nov",
              amount: "-€6.00", avatarColor: Color(hex: "2E2E3A"),
              badge: nil, badgeColor: .clear),
        .init(name: "Miles Lovell-Allen", initials: "ML", subtitle: "7 Sep",
              amount: "-£20.00", avatarColor: Color(hex: "2E2E3A"),
              badge: nil, badgeColor: .clear),
    ]

    static let upcomingPayments: [UpcomingPayment] = [
        .init(name: "Temu", date: "15 Dec", amount: "£18.14"),
        .init(name: "Temu", date: "16 Dec", amount: "£18.14"),
    ]
}

func groupedPounds(_ value: Int) -> String {
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    formatter.groupingSeparator = ","
    return formatter.string(from: NSNumber(value: value)) ?? String(value)
}
