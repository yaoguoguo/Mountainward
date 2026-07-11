import CoreData
import UIKit

final class NewTripViewController: FormViewController {
    private let context: NSManagedObjectContext?
    private var titleField: UITextField!
    private var destinationField: UITextField!
    private var partnersField: UITextField!
    private var objectiveView: PlaceholderTextView!
    private var approachView: PlaceholderTextView!
    private var routeView: PlaceholderTextView!
    private var weatherView: PlaceholderTextView!
    private var accessView: PlaceholderTextView!
    private var riskView: PlaceholderTextView!
    private var emergencyView: PlaceholderTextView!

    init(context: NSManagedObjectContext?) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "新路书"
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        titleField = addTextField(placeholder: "标题")
        destinationField = addTextField(placeholder: "目的地")
        partnersField = addTextField(placeholder: "伙伴")
        objectiveView = addTextView(placeholder: "目标")
        approachView = addTextView(placeholder: "Approach 备注")
        routeView = addTextView(placeholder: "路线计划")
        weatherView = addTextView(placeholder: "天气备注")
        accessView = addTextView(placeholder: "Access 备注")
        riskView = addTextView(placeholder: "风险备注")
        emergencyView = addTextView(placeholder: "Emergency 备注")
        addPrimaryButton(title: "保存路书", action: UIAction { [weak self] _ in self?.save() })
    }

    private func save() {
        guard let context else { return }
        do {
            try CoreDataEntityFactory.createTripPlan(in: context, title: titleField.text ?? "", activityType: .hiking, destinationName: destinationField.text ?? "", partners: partnersField.text, objective: objectiveView.text, approachNote: approachView.text, routePlan: routeView.text, weatherNote: weatherView.text, accessNote: accessView.text, riskNote: riskView.text, emergencyNote: emergencyView.text)
            navigationController?.popViewController(animated: true)
        } catch { showError(error) }
    }
}
