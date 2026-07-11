import Foundation

enum ProjectStatus: String, CaseIterable {
    case planning
    case trying
    case betaFound
    case close
    case sent
    case completed
    case archived

    var displayName: String {
        switch self {
        case .planning: return "计划中"
        case .trying: return "尝试中"
        case .betaFound: return "已找到 Beta"
        case .close: return "接近完成"
        case .sent: return "Sent"
        case .completed: return "已完成"
        case .archived: return "已归档"
        }
    }
}
