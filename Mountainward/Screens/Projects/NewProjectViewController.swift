import CoreData
import UIKit

final class NewProjectViewController: FormViewController {
    private let context: NSManagedObjectContext?
    private var nameField: UITextField!
    private var locationField: UITextField!
    private var gradeField: UITextField!
    private var betaView: PlaceholderTextView!
    private var cruxView: PlaceholderTextView!
    private var nextView: PlaceholderTextView!

    init(context: NSManagedObjectContext?) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "新 Project"
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        nameField = addTextField(placeholder: "名称")
        locationField = addTextField(placeholder: "地点")
        gradeField = addTextField(placeholder: "难度")
        betaView = addTextView(placeholder: "当前 Beta")
        cruxView = addTextView(placeholder: "主要 crux")
        nextView = addTextView(placeholder: "下一次实验")
        addPrimaryButton(title: "保存 Project", action: UIAction { [weak self] _ in self?.save() })
    }

    private func save() {
        guard let context else { return }
        do {
            try CoreDataEntityFactory.createClimbProject(in: context, name: nameField.text ?? "", locationName: locationField.text, grade: gradeField.text, currentBeta: betaView.text, mainCrux: cruxView.text, nextExperiment: nextView.text)
            navigationController?.popViewController(animated: true)
        } catch { showError(error) }
    }
}
