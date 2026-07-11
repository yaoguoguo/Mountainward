import Foundation
import UserNotifications

final class NotificationManager {
    static let shared = NotificationManager()
    private let center = UNUserNotificationCenter.current()

    func requestAuthorization(completion: @escaping (Result<Bool, Error>) -> Void) {
        center.requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            DispatchQueue.main.async {
                if let error { completion(.failure(error)) } else { completion(.success(granted)) }
            }
        }
    }

    func getAuthorizationStatus(completion: @escaping (UNAuthorizationStatus) -> Void) {
        center.getNotificationSettings { settings in
            DispatchQueue.main.async { completion(settings.authorizationStatus) }
        }
    }

    func scheduleReflectionReminder(after interval: TimeInterval = 60 * 60 * 2) {
        schedule(type: .reflectionReminder, after: interval)
    }

    func scheduleTripPackingReminder(after interval: TimeInterval = 60 * 60 * 24) {
        schedule(type: .tripPackingReminder, after: interval)
    }

    func scheduleProjectReminder(after interval: TimeInterval = 60 * 60 * 24 * 3) {
        schedule(type: .projectReminder, after: interval)
    }

    func scheduleWeeklySummary(after interval: TimeInterval = 60 * 60 * 24 * 7) {
        schedule(type: .weeklySummary, after: interval)
    }

    func cancelAllNotifications() {
        center.removeAllPendingNotificationRequests()
        center.removeAllDeliveredNotifications()
    }

    private func schedule(type: NotificationType, after interval: TimeInterval) {
        let content = UNMutableNotificationContent()
        content.title = type.title
        content.body = type.body
        content.sound = .default
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: max(60, interval), repeats: false)
        let request = UNNotificationRequest(identifier: type.identifier, content: content, trigger: trigger)
        center.add(request)
    }
}
