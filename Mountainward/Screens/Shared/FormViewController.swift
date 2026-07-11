import UIKit

class FormViewController: UIViewController {
    let scrollView = UIScrollView()
    let stackView = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppColors.background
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

    func addTextField(placeholder: String, keyboardType: UIKeyboardType = .default) -> UITextField {
        let field = UITextField()
        field.placeholder = placeholder
        field.borderStyle = .roundedRect
        field.keyboardType = keyboardType
        field.backgroundColor = AppColors.cardBackground
        stackView.addArrangedSubview(field)
        return field
    }

    func addTextView(placeholder: String) -> PlaceholderTextView {
        let textView = PlaceholderTextView(placeholder: placeholder)
        textView.heightAnchor.constraint(greaterThanOrEqualToConstant: 96).isActive = true
        stackView.addArrangedSubview(textView)
        return textView
    }

    func addPrimaryButton(title: String, action: UIAction) -> UIButton {
        let button = UIButton(type: .system, primaryAction: action)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = AppTypography.headline
        button.backgroundColor = AppColors.primary
        button.tintColor = .white
        button.layer.cornerRadius = Spacing.cardCornerRadius
        button.heightAnchor.constraint(equalToConstant: 48).isActive = true
        stackView.addArrangedSubview(button)
        return button
    }

    func showError(_ error: Error) {
        let alert = UIAlertController(title: "保存失败", message: error.localizedDescription, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "好", style: .default))
        present(alert, animated: true)
    }
}

final class PlaceholderTextView: UITextView, UITextViewDelegate {
    private let placeholderLabel = UILabel()

    init(placeholder: String) {
        super.init(frame: .zero, textContainer: nil)
        font = AppTypography.body
        backgroundColor = AppColors.cardBackground
        layer.cornerRadius = Spacing.cardCornerRadius
        layer.borderWidth = 0.5
        layer.borderColor = AppColors.border.cgColor
        textContainerInset = UIEdgeInsets(top: Spacing.medium, left: Spacing.medium, bottom: Spacing.medium, right: Spacing.medium)
        placeholderLabel.text = placeholder
        placeholderLabel.textColor = AppColors.textSecondary
        placeholderLabel.font = AppTypography.body
        placeholderLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(placeholderLabel)
        delegate = self
        NSLayoutConstraint.activate([
            placeholderLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Spacing.large),
            placeholderLabel.topAnchor.constraint(equalTo: topAnchor, constant: Spacing.medium)
        ])
    }

    required init?(coder: NSCoder) { nil }

    func textViewDidChange(_ textView: UITextView) {
        placeholderLabel.isHidden = !text.isEmpty
    }
}
