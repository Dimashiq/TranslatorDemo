//
//  TranslationView.swift
//  project2
//
//  Created by Dinmukhammed Manap on 20.01.2026.
//

import UIKit

class TranslationView: UIView, UITextViewDelegate {
    var onTextChanged: ((String) -> Void)?
    var onLanguageChanged: ((Language) -> Void)?
    var bookmarkAction: (() -> Void)?
    
    private var selectedLanguage: Language = .english
    
    private let languageButton: UIButton = {
        var config = UIButton.Configuration.plain()
        config.contentInsets = .zero
        config.image = UIImage(
            systemName: "chevron.up.chevron.down",
            withConfiguration: UIImage.SymbolConfiguration(
                pointSize: 10,
                weight: .medium
            )
        )
        config.imagePlacement = .trailing
        config.imagePadding = 6
        
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.titleLabel?.font = .systemFont(ofSize: 15, weight: .medium)
        button.setTitleColor(.black, for: .normal)
        button.showsMenuAsPrimaryAction = true
        button.contentHorizontalAlignment = .leading
        return button
    }()
    
    private let textView: UITextView = {
        let textView = UITextView()
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.font = .systemFont(ofSize: 20, weight: .bold)
        textView.isScrollEnabled = true
        textView.textContainer.lineBreakMode = .byWordWrapping
        textView.backgroundColor = .systemBackground
        return textView
    }()
    
    private let placeholderLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .lightGray
        label.font = .systemFont(ofSize: 20, weight: .bold)
        return label
    }()
    
    
    private let bookmarkButton: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "bookmark"), for: .normal)
//        button.setImage(UIImage(systemName: "bookmark.fill"), for: .selected)
        button.tintColor = .black
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let headStack: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        return stackView
    }()
    
    private let mainStack: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 12
        return stackView
    }()
    
    init(language: Language, placeholder: String, shouldBookmarkBeHidden: Bool) {
        super.init(frame: .zero)
        configure(language: language, placeholder: placeholder, shouldBookmarkBeHidden: shouldBookmarkBeHidden)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func getText() -> String {
        textView.text
    }
    
    func getLanguage() -> Language {
        selectedLanguage
    }
    
    private func configure(language: Language, placeholder: String, shouldBookmarkBeHidden: Bool) {
        selectedLanguage = language
        placeholderLabel.text = placeholder
        bookmarkButton.isHidden = shouldBookmarkBeHidden
        if shouldBookmarkBeHidden {
            textView.isEditable = false
        }
        textView.delegate = self
        
        bookmarkButton.addTarget(self, action: #selector(bookmarkButtonTapped), for: .touchUpInside)
        
        setupLanguageMenu(selected: selectedLanguage)
    }
    
    @objc
    private func bookmarkButtonTapped() {
        bookmarkAction?()
        bookmarkButton.isSelected.toggle()
 
        
        if(textView.text != "") {
            bookmarkButton.setImage(UIImage(systemName: "bookmark.fill"), for: .selected)
            bookmarkButton.isSelected = true
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
                self?.bookmarkButton.isSelected = false
            }
            showSavedAlert()
        }
    }
    
    private func showSavedAlert() {
        guard let vc = self.findViewController() else { return }

        let alert = UIAlertController(
            title: "Saved",
            message: "Translation saved successfully",
            preferredStyle: .alert
        )

        vc.present(alert, animated: true)

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            alert.dismiss(animated: true)
        }
    }
    
    private func setupUI() {
        backgroundColor = .systemBackground
        layer.cornerRadius = 10
        translatesAutoresizingMaskIntoConstraints = false
        
        setupHeadStack()
        setupMainStack()
        
        addSubview(mainStack)
        
        setupLayout()
        setupTextViewPlaceholder()
    }
    
    private func setupHeadStack() {
        headStack.addArrangedSubview(languageButton)
        headStack.addArrangedSubview(bookmarkButton)
    }
    
    private func setupMainStack() {
        mainStack.addArrangedSubview(headStack)
        mainStack.addArrangedSubview(textView)
    }
    
    private func setupLayout() {
        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: topAnchor, constant: 20),
            mainStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            mainStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            textView.heightAnchor.constraint(equalToConstant: 120)
        ])
    }
    
    private func setupTextViewPlaceholder() {
        textView.addSubview(placeholderLabel)
        
        NSLayoutConstraint.activate([
            placeholderLabel.topAnchor.constraint(equalTo: textView.topAnchor, constant: 8),
            placeholderLabel.leadingAnchor.constraint(equalTo: textView.leadingAnchor, constant: 5)
        ])
        placeholderLabel.isHidden = !textView.isEditable
    }
    
    private func setupLanguageMenu(selected: Language) {
        languageButton.setTitle(selected.title, for: .normal)
        
        let actions = Language.allCases.map { lang in
            UIAction(title: lang.title, state: (lang == selected) ? .on : .off) { [weak self] _ in
                guard let self else { return }
                self.selectedLanguage = lang
                self.setupLanguageMenu(selected: lang)
                self.onLanguageChanged?(lang)
            }
        }
        
        languageButton.menu = UIMenu(title: "", options: [.displayInline], children: actions)
    }
    
    func textViewDidChange(_ textView: UITextView) {
        placeholderLabel.isHidden = !textView.text.isEmpty || !textView.isEditable
        onTextChanged?(textView.text)
    }
    
    func setText(_ text: String) {
        textView.text = text
    }
    
    func setLanguage(_ lang: Language, notify: Bool = false) {
        selectedLanguage = lang
        setupLanguageMenu(selected: lang)
        if notify {
            onLanguageChanged?(lang)
        }
    }
    
    func setText(_ text: String, notify: Bool = false) {
        setText(text)
        placeholderLabel.isHidden = !text.isEmpty || !textView.isEditable
        if notify {
            onTextChanged?(text)
        }
    }
    
}

extension UIView {
    func findViewController() -> UIViewController? {
        var responder: UIResponder? = self

        while let nextResponder = responder?.next {
            if let vc = nextResponder as? UIViewController {
                return vc
            }
            responder = nextResponder
        }

        return nil
    }
}

