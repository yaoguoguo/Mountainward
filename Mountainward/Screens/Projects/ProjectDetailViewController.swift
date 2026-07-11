import CoreData
import UIKit

final class ProjectDetailViewController: DetailStackViewController {
    private let project: NSManagedObject
    private let context: NSManagedObjectContext

    init(project: NSManagedObject, context: NSManagedObjectContext) {
        self.project = project
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = project.stringValue("name")
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        addInfo("难度", project.stringValue("grade"))
        addInfo("地点", project.stringValue("locationName"))
        addInfo("状态", project.stringValue("status"))
        addInfo("尝试次数", "\(project.int32Value("totalAttempts"))")
        addInfo("当前 Beta", project.stringValue("currentBeta"))
        addInfo("主要 crux", project.stringValue("mainCrux"))
        addInfo("下一次实验", project.stringValue("nextExperiment"))
        addInfo("时间线", "后续展示尝试、Beta 更新和完成节点。")
        addButtons()
    }

    private func addButtons() {
        let attempt = UIButton(type: .system, primaryAction: UIAction { _ in })
        attempt.setTitle("添加一次尝试", for: .normal)
        let sent = UIButton(type: .system, primaryAction: UIAction { [weak self] _ in self?.markSent() })
        sent.setTitle("标记完成 / Sent", for: .normal)
        let beta = UIButton(type: .system, primaryAction: UIAction { [weak self] _ in self?.navigationController?.pushViewController(BetaAnnotationViewController(), animated: true) })
        beta.setTitle("添加 Beta 笔记", for: .normal)
        [attempt, sent, beta].forEach { button in
            button.titleLabel?.font = AppTypography.headline
            button.backgroundColor = AppColors.cardBackground
            button.layer.cornerRadius = Spacing.cardCornerRadius
            button.heightAnchor.constraint(equalToConstant: 44).isActive = true
            stackView.addArrangedSubview(button)
        }
    }

    private func markSent() {
        project.setValue(ProjectStatus.sent.rawValue, forKey: "status")
        project.setValue(Date(), forKey: "completedAt")
        project.setValue(Date(), forKey: "updatedAt")
        do { try context.saveIfNeeded(); navigationController?.popViewController(animated: true) } catch { addInfo("保存失败", error.localizedDescription) }
    }
}
