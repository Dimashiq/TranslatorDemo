//
//  ViewController.swift
//  tabbar+unsplash
//
//  Created by Amankeldi Zhetkergen on 14.12.2025.
//

// 4) Add a bookmarks table to TranslatorViewController

import UIKit

final class TranslatorViewController: UIViewController, TranslatorViewOutput {
    let input: TranslatorViewInput
    
    private var bookmarks: [Translation] = []
    
    private let tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .insetGrouped)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.showsVerticalScrollIndicator = false
        tableView.backgroundColor = .systemGray6
        return tableView
    }()
    
    private let translatorTitleLabel: CustomLabel = {
        let label = CustomLabel()
        label.text = "DevHouse IOS"
        return label
    }()
    
    private let translationInputView: TranslationView = {
        let view = TranslationView(language: .english, placeholder: "Enter text", shouldBookmarkBeHidden: false)
        return view
    }()
    
    private let translationOutputView: TranslationView = {
        let view = TranslationView(language: .kazakh, placeholder: "Текст еңгізіңіз", shouldBookmarkBeHidden: true)
        return view
    }()
    
    private let translationStackView: UIStackView = {
        let view = UIStackView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.axis = .vertical
        view.spacing = 5
        view.distribution = .fillEqually
        return view
    }()
    
    init(input: TranslatorViewInput) {
        self.input = input
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGray6
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
        
        setupUI()
        setupTableView()
        setupLayout()
        bindUI()
        
        input.didRequestBookmarks()
    }
    
    private func setupUI() {
        translationStackView.addArrangedSubview(translationInputView)
        translationStackView.addArrangedSubview(translationOutputView)
        
        view.addSubview(translatorTitleLabel)
        view.addSubview(translationStackView)
        view.addSubview(tableView)
    }
    
    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "BookmarkCell")
    }
    
    private func setupLayout() {
        NSLayoutConstraint.activate([
            translatorTitleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            translatorTitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            translationStackView.topAnchor.constraint(equalTo: translatorTitleLabel.bottomAnchor, constant: 25),
            translationStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            translationStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            translationStackView.heightAnchor.constraint(equalToConstant: 400),
            
            tableView.topAnchor.constraint(equalTo: translationStackView.bottomAnchor, constant: 12),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    private func bindUI() {
        translationInputView.onTextChanged = { [weak self] text in
            self?.input.didChangeInputText(text)
        }
        
        translationInputView.onLanguageChanged = { [weak self] lang in
            self?.input.didChangeInputLanguage(lang)
        }
        
        translationOutputView.onLanguageChanged = { [weak self] lang in
            self?.input.didChangeOutputLanguage(lang)
        }
        
        translationInputView.bookmarkAction = { [weak self] in
            guard let self else { return }
            self.input.didAddBookmark(
                inputText: self.translationInputView.getText(),
                inputLang: self.translationInputView.getLanguage(),
                outputText: self.translationOutputView.getText(),
                outputLang: self.translationOutputView.getLanguage()
            )
        }
    }
    
    func setOutputText(_ text: String) {
        DispatchQueue.main.async {
            self.translationOutputView.setText(text)
        }
    }
    
    func showBookmarks(_ bookmarks: [Translation]) {
        DispatchQueue.main.async {
            self.bookmarks = bookmarks
            self.tableView.reloadData()
        }
    }
    
    @objc private func hideKeyboard() {
        view.endEditing(true)
    }
}

extension TranslatorViewController: UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int { 1 }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        bookmarks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let t = bookmarks[indexPath.row]
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "BookmarkCell", for: indexPath)
        var content = cell.defaultContentConfiguration()
        
        content.text = "\(t.inputLanguage.title) → \(t.outputLanguage.title)"
        content.secondaryText = "\(t.inputText)\n\(t.outputText)"
        content.secondaryTextProperties.numberOfLines = 1
        
        cell.contentConfiguration = content
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let t = bookmarks[indexPath.row]
        
        translationInputView.setLanguage(t.inputLanguage, notify: false)
        translationInputView.setText(t.inputText, notify: true)
        
        translationOutputView.setLanguage(t.outputLanguage, notify: false)
        translationOutputView.setText(t.outputText, notify: false)
        
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
    -> UISwipeActionsConfiguration? {
        let t = bookmarks[indexPath.row]
        let delete = UIContextualAction(style: .destructive, title: "Delete") { [weak self] _, _, done in
            self?.input.didRemoveBookmark(t)
            done(true)
        }
        return UISwipeActionsConfiguration(actions: [delete])
    }
}

