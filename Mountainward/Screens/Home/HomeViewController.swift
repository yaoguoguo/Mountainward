import UIKit

final class HomeViewController: UIViewController {
    private let viewModel: HomeViewModel
    private let stackView = UIStackView()

    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        title = "首页"
        tabBarItem = UITabBarItem(title: "首页", image: UIImage(systemName: "mountain.2"), selectedImage: UIImage(systemName: "mountain.2.fill"))
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppColors.background
        configureLayout()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reload()
    }

    private func configureLayout() {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = Spacing.large
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(stackView)
        NSLayoutConstraint.activate([
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: Spacing.large),
            stackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -Spacing.large),
            stackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: Spacing.large),
            stackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -Spacing.large),
            stackView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -Spacing.large * 2)
        ])
    }

    private func reload() {
        stackView.arrangedSubviews.forEach { $0.removeFromSuperview() }
        let dashboard = viewModel.loadDashboard()
        stackView.addArrangedSubview(HomeHeaderView())
        stackView.addArrangedSubview(DashboardCardView(title: "下一次行动", body: dashboard.nextAction))
        stackView.addArrangedSubview(DashboardCardView(title: "最近记录", body: dashboard.recentRecord))
        stackView.addArrangedSubview(DashboardCardView(title: "当前 Project", body: dashboard.currentProject))
        stackView.addArrangedSubview(DashboardCardView(title: "待准备路书", body: dashboard.pendingTrip))
        stackView.addArrangedSubview(DashboardCardView(title: "本周概览", body: dashboard.weeklyOverview))
    }
}
