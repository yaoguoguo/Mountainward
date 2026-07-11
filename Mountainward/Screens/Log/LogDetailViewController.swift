import CoreData
import UIKit

final class LogDetailViewController: DetailStackViewController {
    private let session: NSManagedObject

    init(session: NSManagedObject) {
        self.session = session
        super.init(nibName: nil, bundle: nil)
        title = session.stringValue("title")
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        addInfo("地点", session.stringValue("locationName"))
        addInfo("时长", "\(session.int32Value("durationMinutes")) 分钟")
        addInfo("主观强度", "\(session.int16Value("perceivedEffort"))/10")
        addInfo("复盘", session.stringValue("reflection"))
        addInfo("下一次行动", session.stringValue("nextAction"))
        addInfo("路线尝试", "后续会在这里展示关联的 RouteAttempt。")
    }
}
