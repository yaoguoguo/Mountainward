import UIKit

final class HomeHeaderView: UIView {
    init() {
        super.init(frame: .zero)
        let title = UILabel()
        title.text = "向山"
        title.font = AppTypography.largeTitle
        title.textColor = AppColors.primary
        let subtitle = UILabel()
        subtitle.text = "记录每一次向山而行"
        subtitle.font = AppTypography.body
        subtitle.textColor = AppColors.textSecondary
        let stack = UIStackView(arrangedSubviews: [title, subtitle])
        stack.axis = .vertical
        stack.spacing = Spacing.small
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor),
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    required init?(coder: NSCoder) { nil }
}
