//
//  RegistrationViewController.swift
//  OzinsheDemo
//
//  Created by Yerkegali Abubakirov on 21.04.2026.
//

import UIKit
import SnapKit

class RegistrationViewController: UIViewController, UITextFieldDelegate {

    // MARK: - UI Components

    private lazy var scrollView: UIScrollView = {
        let scroll = UIScrollView()
        scroll.showsVerticalScrollIndicator = false
        scroll.alwaysBounceVertical = true
        return scroll
    }()

    private let contentView = UIView()

    private lazy var backButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        button.tintColor = AppTheme.Colors.primaryText
        button.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
        return button
    }()

    // --- Title ---

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Тіркелу"
        label.font = .ozinshe(.bold, size: 24)
        label.textColor = AppTheme.Colors.primaryText
        return label
    }()

    private lazy var subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Деректерді толтырыңыз"
        label.font = .ozinshe(.regular, size: 16)
        label.textColor = AppTheme.Colors.secondaryText
        return label
    }()

    private lazy var titleStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        stack.axis = .vertical
        stack.spacing = 16
        return stack
    }()

    // --- Email ---

    private lazy var emailLabel: UILabel = makeFieldLabel(text: "Email")

    private lazy var emailTextField: UITextField = {
        let field = makeTextField(placeholder: "Сіздің email", imageName: "message")
        field.keyboardType = .emailAddress
        field.autocapitalizationType = .none
        return field
    }()

    private lazy var emailErrorLabel: UILabel = makeErrorLabel()

    // UIStackView автоматически схлопывает errorLabel когда isHidden = true,
    // поэтому layout ниже корректно сдвигается без ручных constraint-манипуляций
    private lazy var emailFieldStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [emailTextField, emailErrorLabel])
        stack.axis = .vertical
        stack.spacing = 4
        return stack
    }()

    // --- Password ---

    private lazy var passwordLabel: UILabel = makeFieldLabel(text: "Құпия сөз")

    private lazy var showPasswordButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage(named: "show"), for: .normal)
        button.addTarget(self, action: #selector(togglePassword), for: .touchUpInside)
        return button
    }()

    private lazy var passwordTextField: UITextField = {
        let field = makeTextField(placeholder: "Құпия сөзіңіз", imageName: "password")
        field.isSecureTextEntry = true
        field.rightView = makeShowPasswordView(button: showPasswordButton)
        field.rightViewMode = .always
        return field
    }()

    private lazy var passwordErrorLabel: UILabel = makeErrorLabel()

    private lazy var passwordFieldStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [passwordTextField, passwordErrorLabel])
        stack.axis = .vertical
        stack.spacing = 4
        return stack
    }()

    // --- Confirm Password ---

    private lazy var confirmPasswordLabel: UILabel = makeFieldLabel(text: "Құпия сөзді қайталаңыз")

    private lazy var showConfirmPasswordButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage(named: "show"), for: .normal)
        button.addTarget(self, action: #selector(toggleConfirmPassword), for: .touchUpInside)
        return button
    }()

    private lazy var confirmPasswordTextField: UITextField = {
        let field = makeTextField(placeholder: "Құпия сөзіңіз", imageName: "password")
        field.isSecureTextEntry = true
        field.rightView = makeShowPasswordView(button: showConfirmPasswordButton)
        field.rightViewMode = .always
        return field
    }()

    private lazy var confirmPasswordErrorLabel: UILabel = makeErrorLabel()

    private lazy var confirmPasswordFieldStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [confirmPasswordTextField, confirmPasswordErrorLabel])
        stack.axis = .vertical
        stack.spacing = 4
        return stack
    }()

    // --- Register Button ---

    private let registerButtonGradient = CAGradientLayer()

    private lazy var registerButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("Тіркелу", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .ozinshe(.semibold, size: 16)
        button.layer.cornerRadius = 12
        button.layer.masksToBounds = true
        button.addTarget(self, action: #selector(registerTapped), for: .touchUpInside)
        return button
    }()

    // --- Bottom login stack ---

    private lazy var hasAccountLabel: UILabel = {
        let label = UILabel()
        label.text = "Сізде аккаунт бар ма?"
        label.font = .ozinshe(.regular, size: 14)
        label.textColor = AppTheme.Colors.secondaryText
        return label
    }()

    private lazy var loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Кіру", for: .normal)
        button.setTitleColor(UIColor(red: 179/255, green: 118/255, blue: 247/255, alpha: 1), for: .normal)
        button.titleLabel?.font = .ozinshe(.semibold, size: 14)
        button.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)
        return button
    }()

    private lazy var loginStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [hasAccountLabel, loginButton])
        stack.axis = .horizontal
        stack.spacing = 4
        stack.alignment = .center
        return stack
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = AppTheme.Colors.background
        setupUI()
        setupConstraints()
        setupKeyboardObservers()
    }

    // MARK: - Setup UI

    private func setupUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        [backButton, titleStackView,
         emailLabel, emailFieldStack,
         passwordLabel, passwordFieldStack,
         confirmPasswordLabel, confirmPasswordFieldStack,
         registerButton, loginStackView].forEach { contentView.addSubview($0) }

        setupRegisterButtonGradient()

        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)

        emailTextField.delegate = self
        passwordTextField.delegate = self
        confirmPasswordTextField.delegate = self
        [emailTextField, passwordTextField, confirmPasswordTextField].forEach {
            $0.addTarget(self, action: #selector(textFieldEditingChanged(_:)), for: .editingChanged)
        }
    }

    private func setupRegisterButtonGradient() {
        registerButtonGradient.colors = [
            UIColor(red: 0x7E/255.0, green: 0x2D/255.0, blue: 0xFC/255.0, alpha: 1).cgColor,
            UIColor(red: 0xB3/255.0, green: 0x76/255.0, blue: 0xF7/255.0, alpha: 1).cgColor
        ]
        registerButtonGradient.startPoint = CGPoint(x: 0, y: 0.5)
        registerButtonGradient.endPoint = CGPoint(x: 1, y: 0.5)
        registerButtonGradient.cornerRadius = 12
        registerButton.layer.insertSublayer(registerButtonGradient, at: 0)
    }

    // Переиспользуемый стиль TextField — точная копия LoginViewController
    private func makeTextField(placeholder: String, imageName: String) -> UITextField {
        let field = UITextField()
        field.placeholder = placeholder
        field.font = .ozinshe(.regular, size: 14)
        field.borderStyle = .none
        field.backgroundColor = AppTheme.Colors.textFieldBackground
        field.layer.cornerRadius = 12
        field.layer.borderWidth = 1
        field.layer.borderColor = AppTheme.Colors.textFieldBorder.cgColor
        field.leftView = makeIconView(imageName: imageName)
        field.leftViewMode = .always
        return field
    }

    private func makeIconView(imageName: String) -> UIView {
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 48, height: 56))
        let imageView = UIImageView(image: UIImage(named: imageName))
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = AppTheme.Colors.secondaryText
        imageView.frame = CGRect(x: 16, y: 18, width: 20, height: 20)
        container.addSubview(imageView)
        return container
    }

    private func makeShowPasswordView(button: UIButton) -> UIView {
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 48, height: 56))
        button.frame = CGRect(x: 8, y: 16, width: 24, height: 24)
        container.addSubview(button)
        return container
    }

    private func makeFieldLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .ozinshe(.bold, size: 14)
        label.textColor = AppTheme.Colors.primaryText
        return label
    }

    private func makeErrorLabel() -> UILabel {
        let label = UILabel()
        label.font = .ozinshe(.regular, size: 12)
        label.textColor = .systemRed
        label.numberOfLines = 0
        label.isHidden = true
        return label
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        registerButtonGradient.frame = registerButton.bounds
    }

    // MARK: - Constraints

    private func setupConstraints() {
        scrollView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }

        contentView.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.width.equalTo(scrollView)
        }

        backButton.snp.makeConstraints {
            $0.top.equalToSuperview().offset(16)
            $0.left.equalToSuperview().inset(24)
            $0.width.height.equalTo(24)
        }

        titleStackView.snp.makeConstraints {
            $0.top.equalTo(backButton.snp.bottom).offset(16)
            $0.left.right.equalToSuperview().inset(24)
        }

        emailLabel.snp.makeConstraints {
            $0.top.equalTo(titleStackView.snp.bottom).offset(29)
            $0.left.right.equalToSuperview().inset(24)
        }

        emailFieldStack.snp.makeConstraints {
            $0.top.equalTo(emailLabel.snp.bottom).offset(8)
            $0.left.right.equalToSuperview().inset(24)
        }

        // Высота TextField задаётся внутри стека через собственный constraint
        emailTextField.snp.makeConstraints {
            $0.height.equalTo(56)
        }

        passwordLabel.snp.makeConstraints {
            $0.top.equalTo(emailFieldStack.snp.bottom).offset(16)
            $0.left.right.equalToSuperview().inset(24)
        }

        passwordFieldStack.snp.makeConstraints {
            $0.top.equalTo(passwordLabel.snp.bottom).offset(8)
            $0.left.right.equalToSuperview().inset(24)
        }

        passwordTextField.snp.makeConstraints {
            $0.height.equalTo(56)
        }

        confirmPasswordLabel.snp.makeConstraints {
            $0.top.equalTo(passwordFieldStack.snp.bottom).offset(16)
            $0.left.right.equalToSuperview().inset(24)
        }

        confirmPasswordFieldStack.snp.makeConstraints {
            $0.top.equalTo(confirmPasswordLabel.snp.bottom).offset(8)
            $0.left.right.equalToSuperview().inset(24)
        }

        confirmPasswordTextField.snp.makeConstraints {
            $0.height.equalTo(56)
        }

        registerButton.snp.makeConstraints {
            $0.top.equalTo(confirmPasswordFieldStack.snp.bottom).offset(40)
            $0.left.right.equalToSuperview().inset(24)
            $0.height.equalTo(56)
        }

        loginStackView.snp.makeConstraints {
            $0.top.equalTo(registerButton.snp.bottom).offset(24)
            $0.centerX.equalToSuperview()
            $0.bottom.equalToSuperview().inset(32)
        }
    }

    // MARK: - Actions

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    @objc private func backTapped() {
        navigationController?.popViewController(animated: true)
    }

    @objc private func togglePassword() {
        passwordTextField.isSecureTextEntry.toggle()
        showPasswordButton.alpha = passwordTextField.isSecureTextEntry ? 1 : 0.5
    }

    @objc private func toggleConfirmPassword() {
        confirmPasswordTextField.isSecureTextEntry.toggle()
        showConfirmPasswordButton.alpha = confirmPasswordTextField.isSecureTextEntry ? 1 : 0.5
    }

    @objc private func registerTapped() {
        // Задача 4: временная проверка интерфейса ошибки
        showError("Мұндай email-ы бар пайдаланушы тіркелген",
                  for: emailTextField,
                  label: emailErrorLabel)
    }

    @objc private func textFieldEditingChanged(_ sender: UITextField) {
        switch sender {
        case emailTextField: emailErrorLabel.isHidden = true
        case passwordTextField: passwordErrorLabel.isHidden = true
        case confirmPasswordTextField: confirmPasswordErrorLabel.isHidden = true
        default: break
        }
        sender.layer.borderColor = UIColor(red: 179/255, green: 118/255, blue: 247/255, alpha: 1).cgColor
    }

    @objc private func loginTapped() {
        navigationController?.popViewController(animated: true)
    }

    // MARK: - Error Handling

    // Показывает ошибку под конкретным TextField.
    // UIStackView автоматически расширяется вниз — ничего не перекрывается.
    func showError(_ message: String, for field: UITextField, label: UILabel) {
        label.text = message
        label.isHidden = false
        field.layer.borderColor = UIColor.systemRed.cgColor
    }

    func hideError(for field: UITextField, label: UILabel) {
        label.isHidden = true
    }

    // MARK: - Dark Mode

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        guard traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) else { return }
        updateBorderColors()
    }

    private func updateBorderColors() {
        let border = AppTheme.Colors.textFieldBorder.cgColor
        let fields: [(UITextField, UILabel)] = [
            (emailTextField, emailErrorLabel),
            (passwordTextField, passwordErrorLabel),
            (confirmPasswordTextField, confirmPasswordErrorLabel)
        ]
        for (field, errorLabel) in fields where !field.isFirstResponder {
            if !errorLabel.isHidden {
                field.layer.borderColor = UIColor.systemRed.cgColor
            } else if field.text?.isEmpty ?? true {
                field.layer.borderColor = border
            }
        }
    }

    // MARK: - UITextFieldDelegate

    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.layer.borderColor = UIColor(red: 179/255, green: 118/255, blue: 247/255, alpha: 1).cgColor
        switch textField {
        case emailTextField: emailErrorLabel.isHidden = true
        case passwordTextField: passwordErrorLabel.isHidden = true
        case confirmPasswordTextField: confirmPasswordErrorLabel.isHidden = true
        default: break
        }
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField.text?.isEmpty ?? true {
            textField.layer.borderColor = AppTheme.Colors.textFieldBorder.cgColor
            switch textField {
            case emailTextField: emailErrorLabel.isHidden = true
            case passwordTextField: passwordErrorLabel.isHidden = true
            case confirmPasswordTextField: confirmPasswordErrorLabel.isHidden = true
            default: break
            }
        } else {
            let errorLabel: UILabel?
            switch textField {
            case emailTextField: errorLabel = emailErrorLabel
            case passwordTextField: errorLabel = passwordErrorLabel
            case confirmPasswordTextField: errorLabel = confirmPasswordErrorLabel
            default: errorLabel = nil
            }
            if !(errorLabel?.isHidden ?? true) {
                textField.layer.borderColor = UIColor.systemRed.cgColor
            }
        }
    }

    // MARK: - Keyboard

    private func setupKeyboardObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow(_:)),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide(_:)),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }

    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let frame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        let inset = UIEdgeInsets(top: 0, left: 0, bottom: frame.height, right: 0)
        scrollView.contentInset = inset
        scrollView.verticalScrollIndicatorInsets = inset
    }

    @objc private func keyboardWillHide(_ notification: Notification) {
        scrollView.contentInset = .zero
        scrollView.verticalScrollIndicatorInsets = .zero
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}
