import UIKit
import UserNotifications

final class NotificationSettingsViewController: DetailStackViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "通知"
        addInfo("通知用途", "向山可以在活动后提醒你复盘，也可以在出发前提醒你检查装备。")
        addButton("请求通知权限") { NotificationManager.shared.requestAuthorization { [weak self] result in self?.show(result) } }
        addButton("创建示例提醒") {
            NotificationManager.shared.scheduleReflectionReminder()
            NotificationManager.shared.scheduleTripPackingReminder()
            NotificationManager.shared.scheduleProjectReminder()
            NotificationManager.shared.scheduleWeeklySummary()
        }
        addButton("取消全部通知") { NotificationManager.shared.cancelAllNotifications() }
        NotificationManager.shared.getAuthorizationStatus { [weak self] status in self?.addInfo("当前权限", status.displayName) }
    }

    private func addButton(_ title: String, action: @escaping () -> Void) {
        let button = UIButton(type: .system, primaryAction: UIAction { _ in action() })
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = AppTypography.headline
        button.backgroundColor = AppColors.cardBackground
        button.layer.cornerRadius = Spacing.cardCornerRadius
        button.heightAnchor.constraint(equalToConstant: 44).isActive = true
        stackView.addArrangedSubview(button)
    }

    private func show(_ result: Result<Bool, Error>) {
        switch result {
        case .success(let granted): addInfo("授权结果", granted ? "已允许通知" : "未允许通知")
        case .failure(let error): addInfo("授权失败", error.localizedDescription)
        }
    }
}

private extension UNAuthorizationStatus {
    var displayName: String {
        switch self {
        case .notDetermined: return "未询问"
        case .denied: return "已拒绝"
        case .authorized: return "已授权"
        case .provisional: return "临时授权"
        case .ephemeral: return "临时会话授权"
        @unknown default: return "未知"
        }
    }
}
