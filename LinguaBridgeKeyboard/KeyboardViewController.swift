import UIKit

/// Custom keyboard extension entry point.
/// Full UI and translation wiring will be implemented in Step 4.
final class KeyboardViewController: UIInputViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupPlaceholderUI()
    }

    private func setupPlaceholderUI() {
        view.backgroundColor = .systemBackground

        let label = UILabel()
        label.text = "LinguaBridge Keyboard"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}
