import CoreData
import UIKit

final class PackingChecklistViewController: BaseListViewController {
    private let trip: NSManagedObject
    private let context: NSManagedObjectContext
    private var objects: [NSManagedObject] = []

    init(trip: NSManagedObject, context: NSManagedObjectContext) {
        self.trip = trip
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "装备清单"
        emptyMessage = "还没有装备项。先加一件必须带的装备。"
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: UIAction { [weak self] _ in self?.promptAddItem() })
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reload()
    }

    private func reload() {
        objects = trip.mutableSetValue(forKey: "packingItems").allObjects as? [NSManagedObject] ?? []
        objects.sort { $0.stringValue("name") < $1.stringValue("name") }
        let packed = objects.filter { $0.boolValue("isPacked") }.count
        title = "装备准备 \(packed)/\(objects.count)"
        items = objects.map { ListItem(title: ($0.boolValue("isPacked") ? "✓ " : "□ ") + $0.stringValue("name"), subtitle: $0.stringValue("category")) }
    }

    private func promptAddItem() {
        let alert = UIAlertController(title: "添加装备项", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.placeholder = "名称" }
        alert.addAction(UIAlertAction(title: "取消", style: .cancel))
        alert.addAction(UIAlertAction(title: "添加", style: .default) { [weak self] _ in
            guard let self, let name = alert.textFields?.first?.text else { return }
            do { try CoreDataEntityFactory.createPackingItem(in: self.context, tripPlan: self.trip, name: name); self.reload() } catch { }
        })
        present(alert, animated: true)
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let object = objects[indexPath.row]
        object.setValue(!object.boolValue("isPacked"), forKey: "isPacked")
        object.setValue(Date(), forKey: "updatedAt")
        try? context.saveIfNeeded()
        reload()
    }
}
