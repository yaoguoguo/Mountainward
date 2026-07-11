import Foundation

enum ClimbDiscipline: String, CaseIterable {
    case boulder
    case sport
    case trad
    case topRope
    case alpine
    case hikingRoute
    case mountainRoute

    var displayName: String {
        switch self {
        case .boulder: return "抱石"
        case .sport: return "运动攀"
        case .trad: return "传统攀"
        case .topRope: return "顶绳"
        case .alpine: return "阿式"
        case .hikingRoute: return "徒步路线"
        case .mountainRoute: return "登山路线"
        }
    }
}
