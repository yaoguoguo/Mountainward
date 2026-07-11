import UIKit

final class MainTabBarController: UITabBarController {
    private let persistenceController: PersistenceController

    init(persistenceController: PersistenceController) {
        self.persistenceController = persistenceController
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppColors.background
        let context = persistenceController.viewContext
        viewControllers = [
            navigation(HomeViewController(viewModel: HomeViewModel(context: context))),
            navigation(LogListViewController(context: context)),
            navigation(ProjectListViewController(context: context)),
            navigation(TripListViewController(context: context)),
            navigation(GearListViewController(context: context)),
            navigation(GrowthDashboardViewController(context: context))
        ]
    }

    private func navigation(_ controller: UIViewController) -> UINavigationController {
        let nav = UINavigationController(rootViewController: controller)
        nav.navigationBar.prefersLargeTitles = true
        return nav
    }
}
