import UIKit

final class HealthPermissionViewController: DetailStackViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "HealthKit"
        addInfo("为什么需要健康数据", "向山希望读取你的步数、距离、活动能量和运动记录，用于帮助你回顾户外活动和成长趋势。")
        addInfo("读取范围", HealthMetric.allCases.map(\.displayName).joined(separator: "、"))
        let button = UIButton(type: .system, primaryAction: UIAction { [weak self] _ in self?.request() })
        button.setTitle("请求 HealthKit 授权", for: .normal)
        button.titleLabel?.font = AppTypography.headline
        button.backgroundColor = AppColors.primary
        button.tintColor = .white
        button.layer.cornerRadius = Spacing.cardCornerRadius
        button.heightAnchor.constraint(equalToConstant: 48).isActive = true
        stackView.addArrangedSubview(button)
    }

    private func request() {
        HealthKitManager.shared.requestAuthorization { [weak self] result in
            let message: String
            switch result {
            case .success(let granted): message = granted ? "已授权或部分授权。" : "当前设备不可用或用户未授权。"
            case .failure(let error): message = error.localizedDescription
            }
            self?.addInfo("授权结果", message)
        }
    }
}
