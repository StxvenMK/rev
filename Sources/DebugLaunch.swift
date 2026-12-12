import Foundation

enum DebugLaunch {
    static var isScreenshotRun: Bool {
        !(ProcessInfo.processInfo.environment["SCREEN"] ?? "").isEmpty
    }

    private static var screen: String {
        ProcessInfo.processInfo.environment["SCREEN"] ?? ""
    }

    static var tab: Tab {
        switch screen {
        case "invest": return .invest
        case "payments": return .payments
        case "crypto": return .crypto
        case "revpoints": return .revPoints
        default: return .home
        }
    }

    static var overlay: Overlay? {
        switch screen {
        case "wallet": return .wallet
        case "analytics": return .analytics
        case "profile": return .profile
        case "transactions": return .transactions
        default: return nil
        }
    }
}
