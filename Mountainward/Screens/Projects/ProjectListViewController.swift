import CoreData
import UIKit

final class ProjectListViewController: BaseListViewController {
    private let context: NSManagedObjectContext
    private var objects: [NSManagedObject] = []

    init(context: NSManagedObjectContext) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "Project"
        emptyMessage = "还没有 Project。选一条想认真完成的路线。"
        tabBarItem = UITabBarItem(title: "Project", image: UIImage(systemName: "target"), selectedImage: UIImage(systemName: "target"))
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: UIAction { [weak self] _ in self?.navigationController?.pushViewController(NewProjectViewController(context: self?.context), animated: true) })
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reload()
    }

    private func reload() {
        let request = NSFetchRequest<NSManagedObject>(entityName: "ClimbProject")
        request.sortDescriptors = [NSSortDescriptor(key: "updatedAt", ascending: false)]
        objects = (try? context.fetch(request)) ?? []
        items = objects.map { ListItem(title: $0.stringValue("name"), subtitle: "\($0.stringValue("status")) · \($0.stringValue("grade")) · 尝试 \($0.int32Value("totalAttempts")) 次") }
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        navigationController?.pushViewController(ProjectDetailViewController(project: objects[indexPath.row], context: context), animated: true)
    }
}
