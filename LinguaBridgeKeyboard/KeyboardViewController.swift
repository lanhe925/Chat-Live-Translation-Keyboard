import UIKit

/// Lightweight custom keyboard — kept UIKit-only to stay under the 40 MB RAM limit.
final class KeyboardViewController: UIInputViewController {

    // MARK: - State

    private let settings = SettingsManager.shared
    private var draftText = ""
    private var selectedTone: TranslationTone = .casual
    private var selectedRelationship: TranslationRelationship = .friend
    private var isTranslating = false

    // MARK: - UI

    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()

    private let incomingBubble = UILabel()
    private let translateClipboardButton = UIButton(type: .system)
    private let toneButton = UIButton(type: .system)
    private let relationshipButton = UIButton(type: .system)
    private let contextBar = UIStackView()
    private let draftLabel = UILabel()
    private let translateInsertButton = UIButton(type: .system)
    private let statusLabel = UILabel()
    private let keyRowsStack = UIStackView()

    private let qwertyRows: [[String]] = [
        ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"],
        ["A", "S", "D", "F", "G", "H", "J", "K", "L"],
        ["Z", "X", "C", "V", "B", "N", "M"]
    ]

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        selectedTone = settings.defaultTone
        selectedRelationship = settings.defaultRelationship
        configureUI()
        refreshContextBar()
    }

    // MARK: - UI Setup

    private func configureUI() {
        view.backgroundColor = .secondarySystemBackground

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.alwaysBounceVertical = false
        view.addSubview(scrollView)

        contentStack.axis = .vertical
        contentStack.spacing = 6
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentStack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentStack.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 4),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 6),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -6),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -4),
            contentStack.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -12)
        ])

        configureIncomingSection()
        configureContextBar()
        configureDraftSection()
        configureKeyRows()
        configureBottomBar()
    }

    private func configureIncomingSection() {
        translateClipboardButton.setTitle("Translate Copied Text", for: .normal)
        translateClipboardButton.titleLabel?.font = .systemFont(ofSize: 13, weight: .semibold)
        translateClipboardButton.backgroundColor = .systemBlue
        translateClipboardButton.setTitleColor(.white, for: .normal)
        translateClipboardButton.layer.cornerRadius = 8
        translateClipboardButton.contentEdgeInsets = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)
        translateClipboardButton.addTarget(self, action: #selector(translateClipboardTapped), for: .touchUpInside)

        incomingBubble.font = .systemFont(ofSize: 13)
        incomingBubble.textColor = .label
        incomingBubble.numberOfLines = 3
        incomingBubble.text = "Incoming translation appears here"
        incomingBubble.backgroundColor = .systemBackground
        incomingBubble.layer.cornerRadius = 10
        incomingBubble.clipsToBounds = true
        incomingBubble.textAlignment = .left
        incomingBubble.lineBreakMode = .byTruncatingTail

        let padding = UIView()
        incomingBubble.translatesAutoresizingMaskIntoConstraints = false
        padding.addSubview(incomingBubble)
        NSLayoutConstraint.activate([
            incomingBubble.topAnchor.constraint(equalTo: padding.topAnchor, constant: 8),
            incomingBubble.leadingAnchor.constraint(equalTo: padding.leadingAnchor, constant: 10),
            incomingBubble.trailingAnchor.constraint(equalTo: padding.trailingAnchor, constant: -10),
            incomingBubble.bottomAnchor.constraint(equalTo: padding.bottomAnchor, constant: -8),
            padding.heightAnchor.constraint(greaterThanOrEqualToConstant: 36)
        ])

        contentStack.addArrangedSubview(translateClipboardButton)
        contentStack.addArrangedSubview(padding)
    }

    private func configureContextBar() {
        contextBar.axis = .horizontal
        contextBar.spacing = 8
        contextBar.distribution = .fillEqually

        styleMenuButton(toneButton, title: "Tone: Casual")
        styleMenuButton(relationshipButton, title: "Rel: Friend")

        toneButton.addTarget(self, action: #selector(toneTapped), for: .touchUpInside)
        relationshipButton.addTarget(self, action: #selector(relationshipTapped), for: .touchUpInside)

        contextBar.addArrangedSubview(toneButton)
        contextBar.addArrangedSubview(relationshipButton)
        contentStack.addArrangedSubview(contextBar)
    }

    private func configureDraftSection() {
        draftLabel.font = .systemFont(ofSize: 14)
        draftLabel.textColor = .label
        draftLabel.numberOfLines = 2
        draftLabel.text = "Type your message below…"
        draftLabel.backgroundColor = .systemBackground
        draftLabel.layer.cornerRadius = 8
        draftLabel.clipsToBounds = true

        let draftContainer = UIView()
        draftLabel.translatesAutoresizingMaskIntoConstraints = false
        draftContainer.addSubview(draftLabel)
        NSLayoutConstraint.activate([
            draftLabel.topAnchor.constraint(equalTo: draftContainer.topAnchor, constant: 8),
            draftLabel.leadingAnchor.constraint(equalTo: draftContainer.leadingAnchor, constant: 10),
            draftLabel.trailingAnchor.constraint(equalTo: draftContainer.trailingAnchor, constant: -10),
            draftLabel.bottomAnchor.constraint(equalTo: draftContainer.bottomAnchor, constant: -8),
            draftContainer.heightAnchor.constraint(greaterThanOrEqualToConstant: 36)
        ])

        contentStack.addArrangedSubview(draftContainer)
    }

    private func configureKeyRows() {
        keyRowsStack.axis = .vertical
        keyRowsStack.spacing = 4

        for row in qwertyRows {
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.spacing = 3
            rowStack.distribution = .fillEqually

            for key in row {
                let button = makeKeyButton(title: key)
                rowStack.addArrangedSubview(button)
            }
            keyRowsStack.addArrangedSubview(rowStack)
        }

        let spaceRow = UIStackView()
        spaceRow.axis = .horizontal
        spaceRow.spacing = 3

        let spaceButton = makeKeyButton(title: "space")
        spaceButton.addTarget(self, action: #selector(spaceTapped), for: .touchUpInside)
        let backspace = makeKeyButton(title: "⌫")
        backspace.addTarget(self, action: #selector(backspaceTapped), for: .touchUpInside)
        backspace.widthAnchor.constraint(equalToConstant: 52).isActive = true

        spaceRow.addArrangedSubview(spaceButton)
        spaceRow.addArrangedSubview(backspace)

        keyRowsStack.addArrangedSubview(spaceRow)
        contentStack.addArrangedSubview(keyRowsStack)
    }

    private func configureBottomBar() {
        translateInsertButton.setTitle("Translate & Insert", for: .normal)
        translateInsertButton.titleLabel?.font = .systemFont(ofSize: 14, weight: .bold)
        translateInsertButton.backgroundColor = .systemGreen
        translateInsertButton.setTitleColor(.white, for: .normal)
        translateInsertButton.layer.cornerRadius = 8
        translateInsertButton.contentEdgeInsets = UIEdgeInsets(top: 10, left: 12, bottom: 10, right: 12)
        translateInsertButton.addTarget(self, action: #selector(translateInsertTapped), for: .touchUpInside)

        statusLabel.font = .systemFont(ofSize: 11)
        statusLabel.textColor = .secondaryLabel
        statusLabel.textAlignment = .center
        statusLabel.numberOfLines = 2

        contentStack.addArrangedSubview(translateInsertButton)
        contentStack.addArrangedSubview(statusLabel)
    }

  // MARK: - Helpers

    private func makeKeyButton(title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 15, weight: .medium)
        button.backgroundColor = .systemBackground
        button.layer.cornerRadius = 5
        button.heightAnchor.constraint(equalToConstant: 36).isActive = true
        if title != "space" && title != "⌫" {
            button.addTarget(self, action: #selector(keyTapped(_:)), for: .touchUpInside)
        }
        return button
    }

    private func styleMenuButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 12, weight: .medium)
        button.backgroundColor = .systemBackground
        button.layer.cornerRadius = 8
        button.contentEdgeInsets = UIEdgeInsets(top: 6, left: 8, bottom: 6, right: 8)
    }

    private func refreshContextBar() {
        let tier = settings.effectiveTier
        let showContext = tier.supportsToneAndRelationship
        contextBar.isHidden = !showContext
        toneButton.setTitle("Tone: \(selectedTone.displayName)", for: .normal)
        relationshipButton.setTitle("Rel: \(selectedRelationship.displayName)", for: .normal)
        statusLabel.text = "Tier: \(tier.displayName)"
    }

    private func updateDraftDisplay() {
        draftLabel.text = draftText.isEmpty ? "Type your message below…" : draftText
    }

    private func setLoading(_ loading: Bool, message: String? = nil) {
        isTranslating = loading
        translateClipboardButton.isEnabled = !loading
        translateInsertButton.isEnabled = !loading
        if let message {
            statusLabel.text = message
        } else {
            refreshContextBar()
        }
    }

    // MARK: - Key Actions

    @objc private func keyTapped(_ sender: UIButton) {
        guard let key = sender.title(for: .normal) else { return }
        draftText += key.lowercased()
        updateDraftDisplay()
    }

    @objc private func spaceTapped() {
        draftText += " "
        updateDraftDisplay()
    }

    @objc private func backspaceTapped() {
        guard !draftText.isEmpty else { return }
        draftText.removeLast()
        updateDraftDisplay()
    }

    // MARK: - Context Menus

    @objc private func toneTapped() {
        let alert = UIAlertController(title: "Tone", message: nil, preferredStyle: .actionSheet)
        for tone in TranslationTone.allCases {
            alert.addAction(UIAlertAction(title: tone.displayName, style: .default) { [weak self] _ in
                self?.selectedTone = tone
                self?.refreshContextBar()
            })
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    @objc private func relationshipTapped() {
        let alert = UIAlertController(title: "Relationship", message: nil, preferredStyle: .actionSheet)
        for rel in TranslationRelationship.allCases {
            alert.addAction(UIAlertAction(title: rel.displayName, style: .default) { [weak self] _ in
                self?.selectedRelationship = rel
                self?.refreshContextBar()
            })
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    // MARK: - Translation Actions

    @objc private func translateClipboardTapped() {
        guard hasFullAccess else {
            showStatus("Enable Full Access in Settings → Keyboards")
            return
        }
        guard let clipboardText = UIPasteboard.general.string,
              !clipboardText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            showStatus("Clipboard is empty")
            return
        }

        setLoading(true, message: "Translating incoming…")
        Task { @MainActor in
            do {
                let result = try await TranslationManager.shared.translateIncoming(clipboardText)
                incomingBubble.text = result
                setLoading(false)
            } catch {
                incomingBubble.text = error.localizedDescription
                setLoading(false)
            }
        }
    }

    @objc private func translateInsertTapped() {
        let trimmed = draftText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            showStatus("Type a message first")
            return
        }

        setLoading(true, message: "Translating outgoing…")
        Task { @MainActor in
            do {
                let tier = settings.effectiveTier
                let result: String
                if tier.supportsToneAndRelationship {
                    result = try await TranslationManager.shared.translateOutgoing(
                        trimmed,
                        tone: selectedTone,
                        relationship: selectedRelationship
                    )
                } else {
                    result = try await TranslationManager.shared.translateOutgoing(trimmed)
                }
                textDocumentProxy.insertText(result)
                draftText = ""
                updateDraftDisplay()
                setLoading(false)
            } catch {
                showStatus(error.localizedDescription)
                setLoading(false)
            }
        }
    }

    private func showStatus(_ message: String) {
        statusLabel.text = message
    }
}
