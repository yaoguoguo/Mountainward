import Foundation

enum HealthMetric: String, CaseIterable {
    case stepCount
    case distanceWalkingRunning
    case activeEnergyBurned
    case flightsClimbed
    case heartRate
    case workouts

    var displayName: String {
        switch self {
        case .stepCount: return "步数"
        case .distanceWalkingRunning: return "步行/跑步距离"
        case .activeEnergyBurned: return "活动能量"
        case .flightsClimbed: return "爬升楼层"
        case .heartRate: return "心率"
        case .workouts: return "运动记录"
        }
    }
}
