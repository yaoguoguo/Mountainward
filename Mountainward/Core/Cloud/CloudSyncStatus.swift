import Foundation

enum CloudSyncStatus {
    case configured
    case needsCapability
    case requiresDeviceAndAccount

    var title: String {
        switch self {
        case .configured: return "iCloud 同步已配置"
        case .needsCapability: return "请在 Xcode 中开启 iCloud + CloudKit capability"
        case .requiresDeviceAndAccount: return "需要真机和 iCloud 账户测试"
        }
    }

    static var current: [CloudSyncStatus] {
        [.configured, .needsCapability, .requiresDeviceAndAccount]
    }
}
