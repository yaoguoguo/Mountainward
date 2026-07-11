import CoreData
import Foundation

enum CoreDataEntityFactory {
    @discardableResult
    static func createOutdoorSession(
        in context: NSManagedObjectContext,
        title: String,
        activityType: ActivityType,
        date: Date = Date(),
        locationName: String?,
        durationMinutes: Int32,
        perceivedEffort: Int16,
        reflection: String?,
        nextAction: String?
    ) throws -> NSManagedObject {
        let object = NSEntityDescription.insertNewObject(forEntityName: "OutdoorSession", into: context)
        stamp(object)
        object.setValue(title.nonEmptyOr("Untitled Session"), forKey: "title")
        object.setValue(activityType.rawValue, forKey: "activityType")
        object.setValue(date, forKey: "date")
        object.setValue(locationName?.emptyToNil, forKey: "locationName")
        object.setValue(durationMinutes, forKey: "durationMinutes")
        object.setValue(perceivedEffort, forKey: "perceivedEffort")
        object.setValue(reflection?.emptyToNil, forKey: "reflection")
        object.setValue(nextAction?.emptyToNil, forKey: "nextAction")
        try context.saveIfNeeded()
        return object
    }

    @discardableResult
    static func createClimbProject(
        in context: NSManagedObjectContext,
        name: String,
        activityType: ActivityType = .outdoorClimbing,
        locationName: String?,
        grade: String?,
        status: ProjectStatus = .trying,
        currentBeta: String?,
        mainCrux: String?,
        nextExperiment: String?
    ) throws -> NSManagedObject {
        let object = NSEntityDescription.insertNewObject(forEntityName: "ClimbProject", into: context)
        stamp(object)
        object.setValue(name.nonEmptyOr("Untitled Project"), forKey: "name")
        object.setValue(activityType.rawValue, forKey: "activityType")
        object.setValue(locationName?.emptyToNil, forKey: "locationName")
        object.setValue(grade?.emptyToNil, forKey: "grade")
        object.setValue(status.rawValue, forKey: "status")
        object.setValue(Int32(0), forKey: "totalAttempts")
        object.setValue(currentBeta?.emptyToNil, forKey: "currentBeta")
        object.setValue(mainCrux?.emptyToNil, forKey: "mainCrux")
        object.setValue(nextExperiment?.emptyToNil, forKey: "nextExperiment")
        object.setValue(Date(), forKey: "startedAt")
        try context.saveIfNeeded()
        return object
    }

    @discardableResult
    static func createTripPlan(
        in context: NSManagedObjectContext,
        title: String,
        activityType: ActivityType,
        destinationName: String,
        startDate: Date = Date(),
        partners: String?,
        objective: String?,
        approachNote: String?,
        routePlan: String?,
        weatherNote: String?,
        accessNote: String?,
        riskNote: String?,
        emergencyNote: String?
    ) throws -> NSManagedObject {
        let object = NSEntityDescription.insertNewObject(forEntityName: "TripPlan", into: context)
        stamp(object)
        object.setValue(title.nonEmptyOr("Untitled Trip"), forKey: "title")
        object.setValue(activityType.rawValue, forKey: "activityType")
        object.setValue(destinationName.nonEmptyOr("未命名目的地"), forKey: "destinationName")
        object.setValue(startDate, forKey: "startDate")
        object.setValue(partners?.emptyToNil, forKey: "partners")
        object.setValue(objective?.emptyToNil, forKey: "objective")
        object.setValue(approachNote?.emptyToNil, forKey: "approachNote")
        object.setValue(routePlan?.emptyToNil, forKey: "routePlan")
        object.setValue(weatherNote?.emptyToNil, forKey: "weatherNote")
        object.setValue(accessNote?.emptyToNil, forKey: "accessNote")
        object.setValue(riskNote?.emptyToNil, forKey: "riskNote")
        object.setValue(emergencyNote?.emptyToNil, forKey: "emergencyNote")
        object.setValue(false, forKey: "isReady")
        try context.saveIfNeeded()
        return object
    }

    @discardableResult
    static func createPackingItem(
        in context: NSManagedObjectContext,
        tripPlan: NSManagedObject,
        name: String,
        category: GearCategory = .other,
        isRequired: Bool = true
    ) throws -> NSManagedObject {
        let object = NSEntityDescription.insertNewObject(forEntityName: "PackingItem", into: context)
        stamp(object)
        object.setValue(name.nonEmptyOr("装备项"), forKey: "name")
        object.setValue(category.rawValue, forKey: "category")
        object.setValue(false, forKey: "isPacked")
        object.setValue(isRequired, forKey: "isRequired")
        object.setValue(tripPlan, forKey: "tripPlan")
        try context.saveIfNeeded()
        return object
    }

    @discardableResult
    static func createGearItem(
        in context: NSManagedObjectContext,
        name: String,
        category: GearCategory,
        brand: String?,
        condition: String,
        notes: String?
    ) throws -> NSManagedObject {
        let object = NSEntityDescription.insertNewObject(forEntityName: "GearItem", into: context)
        stamp(object)
        object.setValue(name.nonEmptyOr("未命名装备"), forKey: "name")
        object.setValue(category.rawValue, forKey: "category")
        object.setValue(brand?.emptyToNil, forKey: "brand")
        object.setValue(condition.nonEmptyOr("good"), forKey: "condition")
        object.setValue(notes?.emptyToNil, forKey: "notes")
        try context.saveIfNeeded()
        return object
    }

    private static func stamp(_ object: NSManagedObject) {
        let now = Date()
        object.setValue(UUID(), forKey: "id")
        object.setValue(now, forKey: "createdAt")
        object.setValue(now, forKey: "updatedAt")
    }
}

extension NSManagedObjectContext {
    func saveIfNeeded() throws {
        guard hasChanges else { return }
        do {
            try save()
        } catch {
            rollback()
            throw error
        }
    }
}

private extension String {
    var emptyToNil: String? {
        trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? nil : self
    }

    func nonEmptyOr(_ fallback: String) -> String {
        trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? fallback : self
    }
}
