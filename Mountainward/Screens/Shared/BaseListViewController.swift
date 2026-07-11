import UIKit

struct ListItem {
    let title: String
    let subtitle: String
}

class BaseListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    let tableView = UITableView(frame: .zero, style: .insetGrouped)
    var items: [ListItem] = [] { didSet { updateEmptyState() } }
    var emptyMessage = "暂无数据"

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppColors.background
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.backgroundColor = AppColors.background
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        updateEmptyState()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { items.count }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var config = UIListContentConfiguration.subtitleCell()
        let item = items[indexPath.row]
        config.text = item.title
        config.secondaryText = item.subtitle
        config.textProperties.color = AppColors.textPrimary
        config.secondaryTextProperties.color = AppColors.textSecondary
        cell.contentConfiguration = config
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }

    func updateEmptyState() {
        guard isViewLoaded else { return }
        if items.isEmpty {
            let label = UILabel()
            label.text = emptyMessage
            label.textAlignment = .center
            label.textColor = AppColors.textSecondary
            label.font = AppTypography.body
            label.numberOfLines = 0
            tableView.backgroundView = label
        } else {
            tableView.backgroundView = nil
        }
        tableView.reloadData()
    }
}
