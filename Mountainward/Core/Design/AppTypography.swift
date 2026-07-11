import UIKit

enum AppTypography {
    static let largeTitle = UIFont.preferredFont(forTextStyle: .largeTitle).bolded()
    static let title = UIFont.preferredFont(forTextStyle: .title2).bolded()
    static let headline = UIFont.preferredFont(forTextStyle: .headline)
    static let body = UIFont.preferredFont(forTextStyle: .body)
    static let footnote = UIFont.preferredFont(forTextStyle: .footnote)
}

private extension UIFont {
    func bolded() -> UIFont {
        UIFont(descriptor: fontDescriptor.withSymbolicTraits(.traitBold) ?? fontDescriptor, size: pointSize)
    }
}
