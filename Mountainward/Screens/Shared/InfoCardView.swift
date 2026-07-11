import UIKit

class InfoCardView: UIView {
    private let titleLabel = UILabel()
    private let bodyLabel = UILabel()

    init(title: String, body: String) {
        super.init(frame: .zero)
        configure()
        update(title: title, body: body)
    }

    required init?(coder: NSCoder) { nil }

    func update(title: String, body: String) {
        titleLabel.text = title
        bodyLabel.text = body
    }

    private func configure() {
        backgroundColor = AppColors.cardBackground
        layer.cornerRadius = Spacing.cardCornerRadius
        layer.borderWidth = 0.5
        layer.borderColor = AppColors.border.cgColor

        titleLabel.font = AppTypography.headline
        titleLabel.textColor = AppColors.textPrimary
        titleLabel.numberOfLines = 0
        bodyLabel.font = AppTypography.body
        bodyLabel.textColor = AppColors.textSecondary
        bodyLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [titleLabel, bodyLabel])
        stack.axis = .vertical
        stack.spacing = Spacing.small
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Spacing.large),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Spacing.large),
            stack.topAnchor.constraint(equalTo: topAnchor, constant: Spacing.large),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Spacing.large)
        ])
    }
}
