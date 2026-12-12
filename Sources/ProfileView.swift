import SwiftUI
import UIKit

struct AppIconOption: Identifiable {
    let id: String
    let title: String
    let colors: [Color]
    let darkMark: Bool

    static let all: [AppIconOption] = [
        .init(id: "_default", title: "Classic", colors: [Color(hex: "BBD3FF"), .white], darkMark: true),
        .init(id: "AppIcon-Metal", title: "Metal", colors: [Color(hex: "6B5A45"), Color(hex: "2A2118")], darkMark: false),
        .init(id: "AppIcon-Premium", title: "Premium", colors: [Color(hex: "7E9B84"), Color(hex: "3E5747")], darkMark: false),
        .init(id: "AppIcon-Ultra", title: "Ultra", colors: [Color(hex: "D8C9DE"), Color(hex: "111427")], darkMark: false),
        .init(id: "AppIcon-Private", title: "Private", colors: [Color(hex: "4A4A52"), Color(hex: "141418")], darkMark: false)
    ]
}

struct ProfileView: View {
    var onClose: () -> Void
    @State private var showIcons = false
    @State private var currentIcon: String? = UIApplication.shared.alternateIconName

    var body: some View {
        ZStack {
            Theme.darkPage.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    header

                    VStack(spacing: 14) {
                        Text("SA")
                            .font(.aeonik(34, .black))
                            .foregroundStyle(Theme.foreground)
                            .frame(width: 100, height: 100)
                            .background(Circle().fill(Color.white.opacity(0.10)))
                            .overlay(Circle().stroke(Color.white.opacity(0.10), lineWidth: 1))

                        Text("Steven Aluko")
                            .font(.aeonik(30, .black))
                            .foregroundStyle(Theme.foreground)

                        HStack(spacing: 10) {
                            handlePill(icon: "qrcode", text: "@stevenw6i7")
                            handlePill(icon: "simcard.fill", text: "eSIM")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 18)
                    .padding(.bottom, 26)

                    planCard
                        .padding(.bottom, 14)

                    premiumPromo
                        .padding(.bottom, 14)

                    menuCard

                    Button {} label: {
                        Text("Log out")
                            .font(.aeonik(17, .bold))
                            .foregroundStyle(Color(hex: "FF5363"))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal, 18)
                            .frame(height: 56)
                    }
                    .buttonStyle(.plain)
                    .darkCardStyle()
                    .padding(.top, 14)

                    Color.clear.frame(height: 30)
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
            }
        }
        .sheet(isPresented: $showIcons) {
            IconPickerSheet(selection: $currentIcon)
        }
    }

    private var header: some View {
        HStack {
            SheetCloseButton(action: onClose)
            Spacer()
            HStack(spacing: 7) {
                Image(systemName: "diamond.fill")
                    .font(.system(size: 13, weight: .semibold))
                Text("Upgrade")
                    .font(.aeonik(16, .bold))
            }
            .foregroundStyle(Theme.foreground)
            .padding(.horizontal, 16)
            .frame(height: 44)
            .background(Capsule().fill(Color.white.opacity(0.12)))
            .overlay(Capsule().stroke(Color.white.opacity(0.08), lineWidth: 1))
        }
        .padding(.bottom, 10)
    }

    private func handlePill(icon: String, text: String) -> some View {
        HStack(spacing: 7) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
            Text(text)
                .font(.aeonik(15, .bold))
        }
        .foregroundStyle(Theme.foreground)
        .padding(.horizontal, 16)
        .frame(height: 44)
        .background(Capsule().fill(Color.white.opacity(0.10)))
    }

    private var planCard: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 3) {
                Text("Standard")
                    .font(.aeonik(17, .bold))
                    .foregroundStyle(Theme.foreground)
                Text("View plan benefits")
                    .font(.aeonik(14))
                    .foregroundStyle(Theme.darkSecondary)
            }
            Spacer()
            Circle()
                .fill(Color.white.opacity(0.10))
                .frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(Theme.foreground)
                )
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .darkCardStyle()
    }

    private var premiumPromo: some View {
        ZStack(alignment: .topTrailing) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Enjoy 2 months of Premium, on us. Join by 15/12/2026. T&Cs apply")
                        .font(.aeonik(17, .bold))
                        .foregroundStyle(Theme.foreground)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Start free trial")
                        .font(.aeonik(15, .bold))
                        .foregroundStyle(.black)
                        .padding(.horizontal, 18)
                        .frame(height: 40)
                        .background(Capsule().fill(.white))
                }
                .padding(.vertical, 16)
                .padding(.leading, 16)
                .padding(.trailing, 120)
                Spacer(minLength: 0)
            }

            premiumArt
                .padding(.trailing, 6)
                .padding(.top, 12)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(hex: "050506"))
        )
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(alignment: .topTrailing) {
            Image(systemName: "xmark")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(Theme.darkSecondary)
                .padding(12)
        }
    }

    private var premiumArt: some View {
        ZStack(alignment: .trailing) {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(hex: "1B2333"))
                .frame(width: 54, height: 116)
                .overlay(
                    Text("Revolut")
                        .font(.aeonik(8, .bold))
                        .foregroundStyle(.white.opacity(0.55))
                        .rotationEffect(.degrees(90))
                )
                .offset(x: 44, y: 6)
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(hex: "6E7A72"))
                .frame(width: 58, height: 124)
                .overlay(
                    Text("Revolut")
                        .font(.aeonik(8, .bold))
                        .foregroundStyle(.white.opacity(0.7))
                        .rotationEffect(.degrees(90))
                )
                .offset(x: 20, y: 2)
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(LinearGradient(colors: [Color(hex: "4C6B51"), Color(hex: "2C3F30")],
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 64, height: 130)
                .overlay(alignment: .topTrailing) {
                    RoundedRectangle(cornerRadius: 3, style: .continuous)
                        .stroke(.white.opacity(0.5), lineWidth: 1.2)
                        .frame(width: 18, height: 13)
                        .padding(9)
                }
                .overlay(
                    Text("Revolut")
                        .font(.aeonik(9, .black))
                        .foregroundStyle(.white.opacity(0.85))
                        .rotationEffect(.degrees(90))
                )
                .offset(x: -6)
        }
        .frame(width: 150, height: 140)
    }

    private var menuCard: some View {
        VStack(spacing: 0) {
            menuRow(icon: "envelope.fill", title: "Invite friends", subtitle: "Earn £100 or more")
            menuDivider
            menuRow(icon: "gift.fill", title: "Rewards")
            menuDivider
            menuRow(icon: "bubble.left.and.bubble.right.fill", title: "Chats", badge: "20")
            menuDivider
            menuRow(icon: "person.fill", title: "Personal info")
            menuDivider
            menuRow(icon: "building.columns.fill", title: "Account details")
            menuDivider
            Button { showIcons = true } label: {
                menuRow(icon: "app.dashed", title: "App icon", trailing: currentLabel, chevron: true)
            }
            .buttonStyle(.plain)
            menuDivider
            menuRow(icon: "questionmark.circle", title: "Help & support")
        }
        .padding(.vertical, 4)
        .darkCardStyle()
    }

    private var menuDivider: some View {
        Rectangle()
            .fill(Color.white.opacity(0.05))
            .frame(height: 1)
            .padding(.leading, 76)
    }

    private func menuRow(icon: String, title: String, subtitle: String? = nil,
                         badge: String? = nil, trailing: String? = nil,
                         chevron: Bool = false) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(Theme.foreground)
                .frame(width: 26)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.aeonik(17, .medium))
                    .foregroundStyle(Theme.foreground)
                if let subtitle {
                    Text(subtitle)
                        .font(.aeonik(14))
                        .foregroundStyle(Theme.darkSecondary)
                }
            }
            Spacer()
            if let badge {
                Text(badge)
                    .font(.aeonik(13, .bold))
                    .foregroundStyle(.black)
                    .frame(width: 30, height: 30)
                    .background(Circle().fill(.white))
            }
            if let trailing {
                Text(trailing)
                    .font(.aeonik(14))
                    .foregroundStyle(Theme.darkSecondary)
            }
            if chevron {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Theme.darkSecondary)
            }
        }
        .padding(.horizontal, 18)
        .frame(height: 62)
    }

    private var currentLabel: String {
        guard let currentIcon else { return "Classic" }
        return AppIconOption.all.first { $0.id == currentIcon }?.title ?? "Classic"
    }
}

struct IconPickerSheet: View {
    @Binding var selection: String?
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            SheetBackground()

            VStack(alignment: .leading, spacing: 18) {
                HStack {
                    Text("App icon")
                        .font(.aeonik(24, .black))
                        .foregroundStyle(.white)
                    Spacer()
                    SheetCloseButton { dismiss() }
                }

                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 14), count: 3), spacing: 18) {
                    ForEach(AppIconOption.all) { option in
                        Button {
                            apply(option)
                        } label: {
                            VStack(spacing: 8) {
                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                    .fill(LinearGradient(colors: option.colors, startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .frame(height: 88)
                                    .overlay(
                                        Text("R")
                                            .font(.aeonik(30, .black))
                                            .foregroundStyle(option.darkMark ? Color(hex: "141416") : .white)
                                    )
                                    .overlay(alignment: .bottomTrailing) {
                                        if isSelected(option) {
                                            Image(systemName: "checkmark.circle.fill")
                                                .font(.system(size: 20))
                                                .foregroundStyle(.white, Color(hex: "1AC097"))
                                                .padding(7)
                                        }
                                    }
                                Text(option.title)
                                    .font(.aeonik(13, .medium))
                                    .foregroundStyle(.white.opacity(0.75))
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }

                Text("Changes the icon on your Home Screen.")
                    .font(.aeonik(13))
                    .foregroundStyle(.white.opacity(0.45))
                Spacer()
            }
            .padding(20)
            .padding(.top, 8)
        }
        .presentationDetents([.medium, .large])
    }

    private func isSelected(_ option: AppIconOption) -> Bool {
        (option.id == "_default" && selection == nil) || option.id == selection
    }

    private func apply(_ option: AppIconOption) {
        guard UIApplication.shared.supportsAlternateIcons else { return }
        let name = option.id == "_default" ? nil : option.id
        UIApplication.shared.setAlternateIconName(name) { error in
            if error == nil {
                selection = UIApplication.shared.alternateIconName
            }
        }
    }
}
