import CoreData
import Foundation

final class PersistenceController {
    static let shared = PersistenceController()
    static let preview = PersistenceController(inMemory: true)

    let container: NSPersistentCloudKitContainer
    private(set) var loadError: Error?

    var viewContext: NSManagedObjectContext {
        container.viewContext
    }

    init(inMemory: Bool = false) {
        container = NSPersistentCloudKitContainer(name: "Mountainward")

        guard let description = container.persistentStoreDescriptions.first else {
            loadError = PersistenceError.missingStoreDescription
            return
        }

        let shouldUseLocalStoreOnly = inMemory || ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil

        if inMemory {
            description.url = URL(fileURLWithPath: "/dev/null")
            description.cloudKitContainerOptions = nil
        } else if shouldUseLocalStoreOnly {
            description.cloudKitContainerOptions = nil
        } else {
            description.setOption(true as NSNumber, forKey: NSPersistentHistoryTrackingKey)
            description.setOption(true as NSNumber, forKey: NSPersistentStoreRemoteChangeNotificationPostOptionKey)
            description.cloudKitContainerOptions = NSPersistentCloudKitContainerOptions(containerIdentifier: "iCloud.com.example.mountainward")
        }

        container.loadPersistentStores { [weak self] _, error in
            if let error {
                self?.loadError = error
            }
        }

        viewContext.automaticallyMergesChangesFromParent = true
        viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        viewContext.name = "MountainwardViewContext"
    }

    func saveContext() -> Result<Void, Error> {
        save(context: viewContext)
    }

    func save(context: NSManagedObjectContext) -> Result<Void, Error> {
        guard context.hasChanges else { return .success(()) }
        do {
            try context.save()
            return .success(())
        } catch {
            context.rollback()
            return .failure(error)
        }
    }
}

enum PersistenceError: LocalizedError {
    case missingStoreDescription

    var errorDescription: String? {
        switch self {
        case .missingStoreDescription: return "Persistent store description is missing."
        }
    }
}
