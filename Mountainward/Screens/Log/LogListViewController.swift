import CoreData
import UIKit

final class LogListViewController: BaseListViewController {
    private let context: NSManagedObjectContext
    private var objects: [NSManagedObject] = []

    init(context: NSManagedObjectContext) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "记录"
        emptyMessage = "还没有记录。下一次向山，从这里开始。"
        tabBarItem = UITabBarItem(title: "记录", image: UIImage(systemName: "list.bullet.rectangle"), selectedImage: UIImage(systemName: "list.bullet.rectangle.fill"))
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: UIAction { [weak self] _ in self?.addLog() })
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reload()
    }

    private func reload() {
        let request = NSFetchRequest<NSManagedObject>(entityName: "OutdoorSession")
        request.sortDescriptors = [NSSortDescriptor(key: "date", ascending: false)]
        objects = (try? context.fetch(request)) ?? []
        items = objects.map { ListItem(title: $0.stringValue("title"), subtitle: "\($0.stringValue("locationName")) · \($0.int32Value("durationMinutes")) 分钟") }
    }

    private func addLog() {
        navigationController?.pushViewController(NewLogViewController(viewModel: NewLogViewModel(context: context)), animated: true)
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        navigationController?.pushViewController(LogDetailViewController(session: objects[indexPath.row]), animated: true)
    }
}
