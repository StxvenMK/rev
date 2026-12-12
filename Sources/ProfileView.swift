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
            SheetBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    SheetCloseButton(action: onClose)

                    HStack(spacing: 16) {
                        Text("SA")
                            .font(.aeonik(28, .black))
                            .foregroundStyle(.white)
                            .frame(width: 76, height: 76)
                            .background(Circle().fill(Color.white.opacity(0.14)))
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Steven Aluko")
                                .font(.aeonik(24, .black))
                                .foregroundStyle(.white)
                            Text("Personal · @steven")
                                .font(.aeonik(14))
                                .foregroundStyle(.white.opacity(0.6))
                        }
                    }
                    .padding(.top, 4)

                    VStack(spacing: 0) {
                        ProfileRow(symbol: "person.crop.circle", title: "Personal details")
                        divider
                        ProfileRow(symbol: "doc.text", title: "Account & documents")
                        divider
                        ProfileRow(symbol: "lock.shield", title: "Security & privacy")
                        divider
                        Button { showIcons = true } label: {
                            ProfileRow(symbol: "app.dashed", title: "App icon", chevron: true, current: currentLabel)
                        }
                        .buttonStyle(.plain)
                        divider
                        ProfileRow(symbol: "questionmark.circle", title: "Help & support")
                    }
                    .padding(.vertical, 4)
                    .panel(radius: 24)

                    HStack {
                        Text("Log out")
                            .font(.aeonik(16, .bold))
                            .foregroundStyle(Color(hex: "FF5363"))
                        Spacer()
                    }
                    .padding(.horizontal, 18)
                    .frame(height: 52)
                    .panel(radius: 20)

                    Color.clear.frame(height: 30)
                }
                .padding(.horizontal, 18)
                .padding(.top, 8)
            }
        }
        .sheet(isPresented: $showIcons) {
            IconPickerSheet(selection: $currentIcon)
        }
    }

    private var divider: some View {
        Rectangle()
            .fill(Color.white.opacity(0.05))
            .frame(height: 1)
            .padding(.leading, 56)
    }

    private var currentLabel: String {
        guard let currentIcon else { return "Classic" }
        return AppIconOption.all.first { $0.id == currentIcon }?.title ?? "Classic"
    }
}

private struct ProfileRow: View {
    let symbol: String
    let title: String
    var chevron: Bool = false
    var current: String? = nil

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: symbol)
                .font(.system(size: 17, weight: .medium))
                .foregroundStyle(.white.opacity(0.85))
                .frame(width: 26)
            Text(title)
                .font(.aeonik(16, .medium))
                .foregroundStyle(.white)
            Spacer()
            if let current {
                Text(current)
                    .font(.aeonik(14))
                    .foregroundStyle(.white.opacity(0.55))
            }
            if chevron {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.4))
            }
        }
        .padding(.horizontal, 16)
        .frame(height: 56)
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
                                            .font(.aeonik(40, .black))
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
