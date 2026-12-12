import SwiftUI

enum Overlay: String, Identifiable {
    case wallet
    case analytics
    case transactions

    var id: String { rawValue }
}
