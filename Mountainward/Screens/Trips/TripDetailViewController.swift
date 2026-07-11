import CoreData
import UIKit

final class TripDetailViewController: DetailStackViewController {
    private let trip: NSManagedObject
    private let context: NSManagedObjectContext

    init(trip: NSManagedObject, context: NSManagedObjectContext) {
        self.trip = trip
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = trip.stringValue("title")
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        addInfo("目的地", trip.stringValue("destinationName"))
        addInfo("伙伴", trip.stringValue("partners"))
        addInfo("目标", trip.stringValue("objective"))
        addInfo("路线计划", trip.stringValue("routePlan"))
        addInfo("风险", trip.stringValue("riskNote"))
        let progress = packingProgress()
        addInfo("装备清单", "装备准备 \(progress.packed)/\(progress.total)")
        let button = UIButton(type: .system, primaryAction: UIAction { [weak self] _ in
            guard let self else { return }
            self.navigationController?.pushViewController(PackingChecklistViewController(trip: self.trip, context: self.context), animated: true)
        })
        button.setTitle("进入装备清单", for: .normal)
        button.titleLabel?.font = AppTypography.headline
        button.backgroundColor = AppColors.primary
        button.tintColor = .white
        button.layer.cornerRadius = Spacing.cardCornerRadius
        button.heightAnchor.constraint(equalToConstant: 48).isActive = true
        stackView.addArrangedSubview(button)
    }

    private func packingProgress() -> (packed: Int, total: Int) {
        let items = trip.mutableSetValue(forKey: "packingItems").allObjects as? [NSManagedObject] ?? []
        return (items.filter { $0.boolValue("isPacked") }.count, items.count)
    }
}
