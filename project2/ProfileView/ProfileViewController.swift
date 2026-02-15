//
//  ViewController.swift
//  project
//
//  Created by Dinmukhammed Manap on 27.12.2025.
//

import UIKit

final class ProfileViewController: UIViewController, UITextFieldDelegate, ProfileViewOutput {
    private let input: ProfileViewInput
    private var textFieldArray: [Int: UITextField] = [:]
    
    private lazy var profileTitle: CustomLabel = {
        let label = CustomLabel()
        label.text = "DevHouse IOS"
        return label
    }()
    
    private lazy var profileImage: CustomImageView = {
        let imageView = CustomImageView(frame: .zero)
        imageView.image = UIImage(systemName: "person.fill")
        return imageView
    }()
    
    private lazy var profileStackView: CustomStackView = {
        let stackView = CustomStackView()
        return stackView
    }()
    
    private lazy var profileButton: CustomButton = {
        let button = CustomButton()
        button.addTarget(self, action: #selector(didTapButton), for: .touchUpInside)
        return button
    }()
    
    init(input: ProfileViewInput) {
        self.input = input
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        view.backgroundColor = .systemGray6
        let tap = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tap.cancelsTouchesInView = false    
        view.addGestureRecognizer(tap)
        super.viewDidLoad()
        setupStackView()
        setupLayout()
        input.getValue()
    }
    
    private func setupLayout() {
        view.addSubview(profileTitle)
        view.addSubview(profileImage)
        view.addSubview(profileStackView)
        view.addSubview(profileButton)
        
        NSLayoutConstraint.activate([
            profileTitle.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 5),
            profileTitle.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            profileImage.topAnchor.constraint(equalTo: profileTitle.bottomAnchor, constant: 49),
            profileImage.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            profileImage.widthAnchor.constraint(equalToConstant: 120),
            profileImage.heightAnchor.constraint(equalToConstant: 120),
            
            profileStackView.topAnchor.constraint(equalTo: profileImage.bottomAnchor, constant: 45),
            profileStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            profileStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            
            profileButton.topAnchor.constraint(equalTo: profileStackView.bottomAnchor, constant: 28),
            profileButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            profileButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            profileButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func setupStackView() {
        let name = makeRow(x: "Name", y: "Bexultan Abdigali", tag: 0)
        let username = makeRow(x: "Username", y: "beksverysoska", tag: 1)
        let phone = makeRow(x: "Phone number", y: "+7 (775) 777 77 7 7", tag: 2)
        
        profileStackView.addArrangedSubview(name)
        profileStackView.addArrangedSubview(username)
        profileStackView.addArrangedSubview(phone)
    }
    
    private func makeRow(x: String, y: String, tag: Int) -> UIStackView {
        let label = CustomLabel()
        label.text = x
        
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = y
        textField.textAlignment = .right
        textField.borderStyle = .none
        textField.delegate = self
        textField.returnKeyType = .done
        textField.tag = tag
        textFieldArray[tag] = textField
        if tag == 2 {
            textField.keyboardType = .numberPad
        }
        
        let stackView = UIStackView(arrangedSubviews: [label, textField])
        stackView.axis = .horizontal
        stackView.spacing = 30
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        
        return stackView
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        input.didTextSaved(text: textField.text ?? "", tag: textField.tag)
    }
    
    func setValue(val: String, tag: Int) {
        textFieldArray[tag]?.text = val
    }
    
    @objc private func hideKeyboard() {
        view.endEditing(true)
    }
    
    @objc
    func didTapButton() {
        input.didTapButton { image in
            DispatchQueue.main.async {
                self.profileImage.image = image
            }
        }
    }
}

// MARK: - PRESENTER
extension ProfileViewController {
    func update() {
        print("updated")
    }
}

