import UIKit

/// Custom keyboard extension entry point.
/// Step 1: minimal shell — full UI wiring comes in Step 4.
final class KeyboardViewController: UIInputViewController {
    private let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "LinguaBridge Keyboard"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupPlaceholderUI()
        verifyAppGroupAccess()
    }

    private func setupPlaceholderUI() {
        view.backgroundColor = .systemBackground
        view.addSubview(statusLabel)

        NSLayoutConstraint.activate([
            statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    /// Confirms the keyboard extension can read shared App Group settings.
    private func verifyAppGroupAccess() {
        guard let defaults = UserDefaults(suiteName: AppGroupConstants.appGroupIdentifier) else {
            statusLabel.text = "App Group unavailable"
            return
        }

        let native = defaults.string(forKey: AppGroupConstants.SettingsKey.nativeLanguageCode) ?? "not set"
        statusLabel.text = "LinguaBridge · Native: \(native)"
    }
}
