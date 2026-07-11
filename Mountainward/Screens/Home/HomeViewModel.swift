import CoreData
import Foundation

struct HomeDashboard {
    let nextAction: String
    let recentRecord: String
    let currentProject: String
    let pendingTrip: String
    let weeklyOverview: String
}

final class HomeViewModel {
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
    }

    func loadDashboard() -> HomeDashboard {
        let recentSession = fetchObjects(entity: "OutdoorSession", sortKey: "date", ascending: false, limit: 1).first
        let project = fetchObjects(entity: "ClimbProject", sortKey: "updatedAt", ascending: false, limit: 1, predicate: NSPredicate(format: "status != %@", ProjectStatus.archived.rawValue)).first
        let trip = fetchObjects(entity: "TripPlan", sortKey: "startDate", ascending: true, limit: 1).first
        let weekStart = Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        let weekSessions = fetchObjects(entity: "OutdoorSession", sortKey: "date", ascending: false, predicate: NSPredicate(format: "date >= %@", weekStart as NSDate))
        let minutes = weekSessions.reduce(Int32(0)) { $0 + $1.int32Value("durationMinutes") }

        return HomeDashboard(
            nextAction: recentSession?.stringValue("nextAction", fallback: "下次先试：左脚高踩，右手不要急抓终点。") ?? "下次先试：左脚高踩，右手不要急抓终点。",
            recentRecord: recentSession.map { "\($0.stringValue("title")) · \($0.int32Value("durationMinutes")) 分钟" } ?? "还没有记录。下一次向山，从这里开始。",
            currentProject: project.map { "\($0.stringValue("name")) · \($0.stringValue("status"))" } ?? "暂无进行中的 Project。",
            pendingTrip: trip.map { "\($0.stringValue("title")) · \($0.stringValue("destinationName"))" } ?? "暂无待准备路书。",
            weeklyOverview: "本周 \(weekSessions.count) 次活动 · \(minutes) 分钟 · 完成路线数待接入"
        )
    }

    private func fetchObjects(entity: String, sortKey: String, ascending: Bool, limit: Int = 0, predicate: NSPredicate? = nil) -> [NSManagedObject] {
        let request = NSFetchRequest<NSManagedObject>(entityName: entity)
        request.sortDescriptors = [NSSortDescriptor(key: sortKey, ascending: ascending)]
        request.fetchLimit = limit
        request.predicate = predicate
        return (try? context.fetch(request)) ?? []
    }
}
