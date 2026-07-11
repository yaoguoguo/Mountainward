import UIKit

final class NewLogViewController: FormViewController {
    private let viewModel: NewLogViewModel
    private var titleField: UITextField!
    private var locationField: UITextField!
    private var durationField: UITextField!
    private var effortSlider: UISlider!
    private var reflectionView: PlaceholderTextView!
    private var nextActionView: PlaceholderTextView!

    init(viewModel: NewLogViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        title = "新记录"
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        titleField = addTextField(placeholder: "标题")
        locationField = addTextField(placeholder: "地点")
        durationField = addTextField(placeholder: "时长（分钟）", keyboardType: .numberPad)
        effortSlider = UISlider()
        effortSlider.minimumValue = 1
        effortSlider.maximumValue = 10
        effortSlider.value = 5
        stackView.addArrangedSubview(InfoCardView(title: "活动类型", body: "第一版默认：野攀，可在后续表单中扩展选择器。"))
        stackView.addArrangedSubview(effortSlider)
        reflectionView = addTextView(placeholder: "复盘")
        nextActionView = addTextView(placeholder: "下一次行动")
        addPrimaryButton(title: "保存记录", action: UIAction { [weak self] _ in self?.save() })
    }

    private func save() {
        do {
            try viewModel.create(title: titleField.text ?? "", location: locationField.text, duration: durationField.text ?? "0", effort: effortSlider.value, reflection: reflectionView.text, nextAction: nextActionView.text)
            navigationController?.popViewController(animated: true)
        } catch { showError(error) }
    }
}
