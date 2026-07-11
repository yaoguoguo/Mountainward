import Foundation

enum SessionResult: String, CaseIterable {
    case flash
    case onsight
    case send
    case redpoint
    case attempt
    case `repeat`
    case failed
    case completed

    var displayName: String {
        switch self {
        case .flash: return "Flash"
        case .onsight: return "Onsight"
        case .send: return "Send"
        case .redpoint: return "Redpoint"
        case .attempt: return "尝试"
        case .repeat: return "复刷"
        case .failed: return "失败"
        case .completed: return "完成"
        }
    }
}
