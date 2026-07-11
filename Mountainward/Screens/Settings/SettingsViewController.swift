import UIKit

final class SettingsViewController: UITableViewController {
    private let sections: [[String]] = [
        CloudSyncStatus.current.map(\.title),
        ["HealthKit 授权", "通知权限"],
        ["数据管理（占位）", "关于向山"]
    ]

    init() {
        super.init(style: .insetGrouped)
        title = "设置"
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppColors.background
    }

    override func numberOfSections(in tableView: UITableView) -> Int { sections.count }
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { sections[section].count }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        cell.textLabel?.text = sections[indexPath.section][indexPath.row]
        cell.textLabel?.textColor = AppColors.textPrimary
        cell.detailTextLabel?.textColor = AppColors.textSecondary
        if indexPath.section == 0 { cell.detailTextLabel?.text = "CloudKit private database 准备项" }
        if indexPath.section > 0 { cell.accessoryType = .disclosureIndicator }
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard indexPath.section == 1 else { return }
        if indexPath.row == 0 { navigationController?.pushViewController(HealthPermissionViewController(), animated: true) }
        if indexPath.row == 1 { navigationController?.pushViewController(NotificationSettingsViewController(), animated: true) }
    }
}
