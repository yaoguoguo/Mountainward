import CoreData
import XCTest
@testable import Mountainward

final class PersistenceControllerTests: XCTestCase {
    func testInMemoryStoreCreatesSessionProjectTripPackingAndGear() throws {
        let controller = PersistenceController(inMemory: true)
        XCTAssertNil(controller.loadError)
        let context = controller.viewContext

        let session = try CoreDataEntityFactory.createOutdoorSession(in: context, title: "晚间抱石", activityType: .climbingGym, locationName: "岩馆", durationMinutes: 90, perceivedEffort: 7, reflection: "脚法需要更安静", nextAction: "先读线再上")
        let project = try CoreDataEntityFactory.createClimbProject(in: context, name: "青苔屋檐", locationName: "白河", grade: "5.11a", currentBeta: "左脚高踩", mainCrux: "出屋檐", nextExperiment: "先找中间休息点")
        let trip = try CoreDataEntityFactory.createTripPlan(in: context, title: "周末白河", activityType: .outdoorClimbing, destinationName: "白河", partners: "Alex", objective: "Project", approachNote: "早出发", routePlan: "先热身", weatherNote: "看风", accessNote: "停车", riskNote: "落石", emergencyNote: "备用撤退")
        let packing = try CoreDataEntityFactory.createPackingItem(in: context, tripPlan: trip, name: "头盔")
        let gear = try CoreDataEntityFactory.createGearItem(in: context, name: "Miura", category: .shoes, brand: "La Sportiva", condition: "good", notes: nil)

        XCTAssertEqual(session.stringValue("title"), "晚间抱石")
        XCTAssertEqual(project.stringValue("status"), ProjectStatus.trying.rawValue)
        XCTAssertEqual(trip.stringValue("destinationName"), "白河")
        XCTAssertFalse(packing.boolValue("isPacked"))
        XCTAssertEqual(gear.stringValue("category"), GearCategory.shoes.rawValue)
    }
}
