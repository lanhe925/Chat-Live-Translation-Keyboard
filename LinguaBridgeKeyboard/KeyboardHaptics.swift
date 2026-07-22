import UIKit

enum KeyboardHaptics {
    private static let light = UIImpactFeedbackGenerator(style: .light)
    private static let medium = UIImpactFeedbackGenerator(style: .medium)

    static func keyPress() {
        light.prepare()
        light.impactOccurred()
    }

    static func action() {
        medium.prepare()
        medium.impactOccurred()
    }
}
