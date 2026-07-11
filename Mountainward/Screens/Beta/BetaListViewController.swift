import CoreData
import UIKit

final class BetaListViewController: BaseListViewController {
    private let context: NSManagedObjectContext
    private var objects: [NSManagedObject] = []

    init(context: NSManagedObjectContext) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "Beta"
        emptyMessage = "还没有 Beta 笔记。"
    }

    required init?(coder: NSCoder) { nil }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let request = NSFetchRequest<NSManagedObject>(entityName: "BetaNote")
        request.sortDescriptors = [NSSortDescriptor(key: "updatedAt", ascending: false)]
        objects = (try? context.fetch(request)) ?? []
        items = objects.map { ListItem(title: $0.stringValue("title"), subtitle: $0.stringValue("nextExperiment")) }
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        navigationController?.pushViewController(BetaDetailViewController(note: objects[indexPath.row]), animated: true)
    }
}
