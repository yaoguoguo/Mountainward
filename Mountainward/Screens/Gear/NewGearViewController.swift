import CoreData
import UIKit

final class NewGearViewController: FormViewController {
    private let context: NSManagedObjectContext?
    private var nameField: UITextField!
    private var brandField: UITextField!
    private var notesView: PlaceholderTextView!

    init(context: NSManagedObjectContext?) {
        self.context = context
        super.init(nibName: nil, bundle: nil)
        title = "新装备"
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        nameField = addTextField(placeholder: "名称")
        brandField = addTextField(placeholder: "品牌")
        stackView.addArrangedSubview(InfoCardView(title: "分类", body: "第一版默认 other，后续扩展分类选择器。"))
        notesView = addTextView(placeholder: "备注")
        addPrimaryButton(title: "保存装备", action: UIAction { [weak self] _ in self?.save() })
    }

    private func save() {
        guard let context else { return }
        do {
            try CoreDataEntityFactory.createGearItem(in: context, name: nameField.text ?? "", category: .other, brand: brandField.text, condition: "good", notes: notesView.text)
            navigationController?.popViewController(animated: true)
        } catch { showError(error) }
    }
}
