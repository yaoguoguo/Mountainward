import CoreData
import Foundation

protocol CoreDataStack {
    var viewContext: NSManagedObjectContext { get }
    func saveContext() -> Result<Void, Error>
}

extension PersistenceController: CoreDataStack {}
