import UIKit

enum AppColors {
    static let background = UIColor { trait in
        trait.userInterfaceStyle == .dark ? UIColor.systemBackground : UIColor(red: 0.97, green: 0.96, blue: 0.93, alpha: 1.0)
    }
    static let cardBackground = UIColor { trait in
        trait.userInterfaceStyle == .dark ? UIColor.secondarySystemBackground : UIColor.white.withAlphaComponent(0.92)
    }
    static let primary = UIColor(red: 0.11, green: 0.23, blue: 0.18, alpha: 1.0)
    static let accent = UIColor(red: 0.78, green: 0.40, blue: 0.18, alpha: 1.0)
    static let textPrimary = UIColor.label
    static let textSecondary = UIColor.secondaryLabel
    static let border = UIColor.separator
}
