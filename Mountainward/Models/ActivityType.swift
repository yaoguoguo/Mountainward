import Foundation

enum ActivityType: String, CaseIterable {
    case climbingGym
    case outdoorClimbing
    case hiking
    case mountaineering

    var displayName: String {
        switch self {
        case .climbingGym: return "岩馆攀岩"
        case .outdoorClimbing: return "野攀"
        case .hiking: return "徒步"
        case .mountaineering: return "登山"
        }
    }
}
