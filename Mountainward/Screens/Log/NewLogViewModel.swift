import CoreData
import Foundation

final class NewLogViewModel {
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) { self.context = context }

    func create(title: String, location: String?, duration: String, effort: Float, reflection: String?, nextAction: String?) throws {
        let minutes = Int32(duration) ?? 0
        try CoreDataEntityFactory.createOutdoorSession(in: context, title: title, activityType: .outdoorClimbing, locationName: location, durationMinutes: minutes, perceivedEffort: Int16(effort.rounded()), reflection: reflection, nextAction: nextAction)
    }
}
