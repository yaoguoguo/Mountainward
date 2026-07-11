import CoreData
import UIKit

final class GearListViewController: BaseListViewController {
    private let context: NSManagedObjectContext
    private var objects: [NSManagedObject] = []

    init(context: NSManagedObjectContext) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "装备"
        emptyMessage = "还没有装备。先把鞋、安全带或头盔加入装备库。"
        tabBarItem = UITabBarItem(title: "装备", image: UIImage(systemName: "backpack"), selectedImage: UIImage(systemName: "backpack.fill"))
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: UIAction { [weak self] _ in self?.navigationController?.pushViewController(NewGearViewController(context: self?.context), animated: true) })
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let request = NSFetchRequest<NSManagedObject>(entityName: "GearItem")
        request.sortDescriptors = [NSSortDescriptor(key: "category", ascending: true), NSSortDescriptor(key: "name", ascending: true)]
        objects = (try? context.fetch(request)) ?? []
        items = objects.map { ListItem(title: $0.stringValue("name"), subtitle: "\($0.stringValue("category")) · \($0.stringValue("condition"))") }
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        navigationController?.pushViewController(GearDetailViewController(item: objects[indexPath.row], context: context), animated: true)
    }
}
