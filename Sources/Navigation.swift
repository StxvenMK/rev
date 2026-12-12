import SwiftUI

enum Overlay: String, Identifiable {
    case wallet
    case analytics
    case transactions
    case profile

    var id: String { rawValue }
}
