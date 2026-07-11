import CoreData
import Foundation

extension NSManagedObject {
    func stringValue(_ key: String, fallback: String = "-") -> String {
        value(forKey: key) as? String ?? fallback
    }

    func dateValue(_ key: String) -> Date? {
        value(forKey: key) as? Date
    }

    func int32Value(_ key: String) -> Int32 {
        value(forKey: key) as? Int32 ?? 0
    }

    func int16Value(_ key: String) -> Int16 {
        value(forKey: key) as? Int16 ?? 0
    }

    func boolValue(_ key: String) -> Bool {
        value(forKey: key) as? Bool ?? false
    }
}
