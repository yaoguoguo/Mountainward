import CoreData
import UIKit

final class GrowthDashboardViewController: DetailStackViewController {
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "成长"
        tabBarItem = UITabBarItem(title: "成长", image: UIImage(systemName: "chart.line.uptrend.xyaxis"), selectedImage: UIImage(systemName: "chart.line.uptrend.xyaxis"))
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "设置", style: .plain, target: self, action: #selector(openSettings))
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reload()
    }

    private func reload() {
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        let sessions = fetch("OutdoorSession")
        let projects = fetch("ClimbProject")
        let completed = projects.filter { [ProjectStatus.sent.rawValue, ProjectStatus.completed.rawValue].contains($0.stringValue("status")) }
        let monthStart = Calendar.current.date(from: Calendar.current.dateComponents([.year, .month], from: Date())) ?? Date()
        let monthSessions = sessions.filter { ($0.dateValue("date") ?? .distantPast) >= monthStart }
        let totalMinutes = sessions.reduce(Int32(0)) { $0 + $1.int32Value("durationMinutes") }
        addInfo("总 session 数", "\(sessions.count)")
        addInfo("本月 session 数", "\(monthSessions.count)")
        addInfo("总时长", "\(totalMinutes) 分钟")
        addInfo("完成路线数", "后续从 RouteAttempt 统计")
        addInfo("Project 数", "\(projects.count)")
        addInfo("已完成 Project 数", "\(completed.count)")
        addInfo("最近常见失败原因", "占位：脚点、读线、耐力、天气")
        addInfo("HealthKit 数据入口", "从设置页授权后，未来展示步数、距离、心率和 workout 趋势。")
    }

    private func fetch(_ entity: String) -> [NSManagedObject] {
        (try? context.fetch(NSFetchRequest<NSManagedObject>(entityName: entity))) ?? []
    }

    @objc private func openSettings() {
        navigationController?.pushViewController(SettingsViewController(), animated: true)
    }
}
