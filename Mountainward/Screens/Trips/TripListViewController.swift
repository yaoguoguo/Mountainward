import CoreData
import UIKit

final class TripListViewController: BaseListViewController {
    private let context: NSManagedObjectContext
    private var objects: [NSManagedObject] = []

    init(context: NSManagedObjectContext) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "路书"
        emptyMessage = "还没有路书。下一次出发前，把路线和装备先写下来。"
        tabBarItem = UITabBarItem(title: "路书", image: UIImage(systemName: "map"), selectedImage: UIImage(systemName: "map.fill"))
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: UIAction { [weak self] _ in self?.navigationController?.pushViewController(NewTripViewController(context: self?.context), animated: true) })
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let request = NSFetchRequest<NSManagedObject>(entityName: "TripPlan")
        request.sortDescriptors = [NSSortDescriptor(key: "startDate", ascending: true)]
        objects = (try? context.fetch(request)) ?? []
        items = objects.map { ListItem(title: $0.stringValue("title"), subtitle: $0.stringValue("destinationName")) }
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        navigationController?.pushViewController(TripDetailViewController(trip: objects[indexPath.row], context: context), animated: true)
    }
}
