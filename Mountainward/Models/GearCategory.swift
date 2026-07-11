import Foundation

enum GearCategory: String, CaseIterable {
    case shoes
    case harness
    case helmet
    case rope
    case quickdraw
    case belayDevice
    case protection
    case crashPad
    case clothing
    case navigation
    case emergency
    case foodWater
    case other

    var displayName: String {
        switch self {
        case .shoes: return "鞋"
        case .harness: return "安全带"
        case .helmet: return "头盔"
        case .rope: return "绳索"
        case .quickdraw: return "快挂"
        case .belayDevice: return "保护器"
        case .protection: return "保护装备"
        case .crashPad: return "抱石垫"
        case .clothing: return "服装"
        case .navigation: return "导航"
        case .emergency: return "应急"
        case .foodWater: return "食物饮水"
        case .other: return "其他"
        }
    }
}
