import CoreData
import UIKit

final class GearDetailViewController: DetailStackViewController {
    private let item: NSManagedObject
    private let context: NSManagedObjectContext

    init(item: NSManagedObject, context: NSManagedObjectContext) {
        self.item = item
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = item.stringValue("name")
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        addInfo("分类", item.stringValue("category"))
        addInfo("品牌", item.stringValue("brand"))
        addInfo("状态", item.stringValue("condition"))
        addInfo("上次检查", item.dateValue("lastCheckedAt").map { DateFormatterFactory.mediumDate().string(from: $0) } ?? "还未检查")
        addInfo("备注", item.stringValue("notes"))
        let button = UIButton(type: .system, primaryAction: UIAction { [weak self] _ in self?.markChecked() })
        button.setTitle("标记为已检查", for: .normal)
        button.titleLabel?.font = AppTypography.headline
        button.backgroundColor = AppColors.primary
        button.tintColor = .white
        button.layer.cornerRadius = Spacing.cardCornerRadius
        button.heightAnchor.constraint(equalToConstant: 48).isActive = true
        stackView.addArrangedSubview(button)
    }

    private func markChecked() {
        item.setValue(Date(), forKey: "lastCheckedAt")
        item.setValue("good", forKey: "condition")
        try? context.saveIfNeeded()
        navigationController?.popViewController(animated: true)
    }
}
