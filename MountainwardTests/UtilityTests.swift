import XCTest
@testable import Mountainward

final class UtilityTests: XCTestCase {
    func testDateFormatterUsesChineseLocale() {
        XCTAssertEqual(DateFormatterFactory.mediumDate().locale.identifier, "zh_CN")
    }

    func testNotificationTypeCopyIsStable() {
        XCTAssertEqual(NotificationType.reflectionReminder.identifier, "mountainward.reflectionReminder")
        XCTAssertEqual(NotificationType.tripPackingReminder.body, "明天出发前，检查一下装备清单。")
    }
}
