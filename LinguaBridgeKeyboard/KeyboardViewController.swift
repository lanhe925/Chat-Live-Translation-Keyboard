import UIKit

/// Entry point for the LinguaBridge custom keyboard extension.
/// Full keyboard UI and translation wiring will be implemented in Step 4.
final class KeyboardViewController: UIInputViewController {
    private let placeholderLabel: UILabel = {
        let label = UILabel()
        label.text = "LinguaBridge Keyboard"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.addSubview(placeholderLabel)

        NSLayoutConstraint.activate([
            placeholderLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            placeholderLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        // Keyboard extensions must stay lightweight; avoid heavy subviews until Step 4.
    }
}
