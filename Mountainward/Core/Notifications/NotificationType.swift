import Foundation

enum NotificationType: String, CaseIterable {
    case reflectionReminder
    case tripPackingReminder
    case projectReminder
    case weeklySummary

    var identifier: String { "mountainward.\(rawValue)" }

    var title: String {
        switch self {
        case .reflectionReminder: return "向山复盘"
        case .tripPackingReminder: return "装备检查"
        case .projectReminder: return "Project 再尝试"
        case .weeklySummary: return "本周向山总结"
        }
    }

    var body: String {
        switch self {
        case .reflectionReminder: return "今天的向山记录还没复盘，要不要写一句下次行动？"
        case .tripPackingReminder: return "明天出发前，检查一下装备清单。"
        case .projectReminder: return "你的 Project 可以再试一次：先看看上次的 Beta。"
        case .weeklySummary: return "本周向山总结已准备好。"
        }
    }
}
