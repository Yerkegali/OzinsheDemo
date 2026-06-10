//
//  LoginViewController.swift
//  OzinsheDemo
//
//  Created by Yerkegali Abubakirov on 21.04.2026.
//

import UIKit
import SnapKit

class LoginViewController: UIViewController, UITextFieldDelegate {

    // MARK: - UI Components

    // UIScrollView позволяет экрану скроллиться на маленьких экранах
    // или когда клавиатура поднимается вверх
    private lazy var scrollView: UIScrollView = {
        let scroll = UIScrollView()
        scroll.showsVerticalScrollIndicator = false
        scroll.alwaysBounceVertical = true
        return scroll
    }()

    // contentView — единственный прямой дочерний view для scrollView.
    // Все остальные элементы добавляются внутрь contentView.
    private let contentView = UIView()

    private lazy var backButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        button.tintColor = AppTheme.Colors.primaryText
        button.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
        return button
    }()

    // --- TitleStackView ---

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Сәлем"
        label.font = .ozinshe(.bold, size: 24)
        label.textColor = AppTheme.Colors.primaryText
        return label
    }()

    private lazy var subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Аккаунтқа кіріңіз"
        label.font = .ozinshe(.regular, size: 16)
        label.textColor = AppTheme.Colors.secondaryText
        return label
    }()

    // UIStackView автоматически управляет отступами между titleLabel и subtitleLabel.
    // Это удобнее, чем вручную прописывать constraint между двумя labels.
    private lazy var titleStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        stack.axis = .vertical
        stack.spacing = 16
        return stack
    }()

    // --- Email Section ---

    private lazy var emailLabel: UILabel = {
        let label = UILabel()
        label.text = "Email"
        label.font = .ozinshe(.bold, size: 14)
        label.textColor = AppTheme.Colors.primaryText
        return label
    }()

    private lazy var emailTextField: UITextField = {
        let field = UITextField()
        field.placeholder = "Сіздің email"
        field.font = .ozinshe(.regular, size: 14)
        field.borderStyle = .none
        field.backgroundColor = AppTheme.Colors.textFieldBackground
        field.layer.cornerRadius = 12
        field.layer.borderWidth = 1
        field.layer.borderColor = AppTheme.Colors.textFieldBorder.cgColor
        field.keyboardType = .emailAddress
        field.autocapitalizationType = .none
        // makeIconView создаёт UIView-обёртку с иконкой — стандартный способ
        // добавить иконку в UITextField без subclass
        field.leftView = makeIconView(imageName: "message")
        field.leftViewMode = .always
        return field
    }()

    private lazy var emailErrorLabel: UILabel = {
        let label = UILabel()
        label.font = .ozinshe(.regular, size: 12)
        label.textColor = .systemRed
        label.numberOfLines = 0
        label.isHidden = true
        return label
    }()

    // UIStackView схлопывает errorLabel когда isHidden = true —
    // layout ниже сдвигается автоматически без ручных constraint-манипуляций
    private lazy var emailFieldStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [emailTextField, emailErrorLabel])
        stack.axis = .vertical
        stack.spacing = 4
        return stack
    }()

    // --- Password Section ---

    private lazy var passwordLabel: UILabel = {
        let label = UILabel()
        label.text = "Құпия сөз"
        label.font = .ozinshe(.bold, size: 14)
        label.textColor = AppTheme.Colors.primaryText
        return label
    }()

    // showPasswordButton вынесен как отдельное свойство,
    // чтобы обращаться к нему в @objc func togglePassword()
    private lazy var showPasswordButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage(named: "show"), for: .normal)
        button.addTarget(self, action: #selector(togglePassword), for: .touchUpInside)
        return button
    }()

    private lazy var passwordTextField: UITextField = {
        let field = UITextField()
        field.placeholder = "Құпия сөзіңіз"
        field.font = .ozinshe(.regular, size: 14)
        field.borderStyle = .none
        field.backgroundColor = AppTheme.Colors.textFieldBackground
        field.layer.cornerRadius = 12
        field.layer.borderWidth = 1
        field.layer.borderColor = AppTheme.Colors.textFieldBorder.cgColor
        field.isSecureTextEntry = true
        field.leftView = makeIconView(imageName: "password")
        field.leftViewMode = .always
        field.rightView = makeShowPasswordView()
        field.rightViewMode = .always
        return field
    }()

    private lazy var forgotPasswordButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Құпия сөзді ұмыттыңыз ба?", for: .normal)
        button.setTitleColor(AppColor.primary500.uiColor, for: .normal)
        button.titleLabel?.font = .ozinshe(.semibold, size: 14)
        button.addTarget(self, action: #selector(forgotPasswordTapped), for: .touchUpInside)
        return button
    }()

    private let loginButtonGradient = CAGradientLayer()

    private lazy var loginButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("Кіру", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .ozinshe(.semibold, size: 16)
        button.layer.cornerRadius = 12
        button.layer.masksToBounds = true
        button.addTarget(self, action: #selector(loginTapped), for: .touchUpInside)
        return button
    }()

    // --- Registration StackView ---

    private lazy var noAccountLabel: UILabel = {
        let label = UILabel()
        label.text = "Аккаунтыңыз жоқ па?"
        label.font = .ozinshe(.regular, size: 14)
        label.textColor = AppTheme.Colors.secondaryText
        return label
    }()

    private lazy var registerButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Тіркелу", for: .normal)
        button.setTitleColor(UIColor(red: 179/255, green: 118/255, blue: 247/255, alpha: 1), for: .normal)
        button.titleLabel?.font = .ozinshe(.semibold, size: 14)
        button.addTarget(self, action: #selector(registerTapped), for: .touchUpInside)
        return button
    }()

    // Горизонтальный стек удобен здесь, потому что элементы идут в ряд
    // и нам не нужны ручные constraints между noAccountLabel и registerButton
    private lazy var registrationStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [noAccountLabel, registerButton])
        stack.axis = .horizontal
        stack.spacing = 4
        stack.alignment = .center
        return stack
    }()

    private lazy var dividerLabel: UILabel = {
        let label = UILabel()
        label.text = "Немесе"
        label.font = .ozinshe(.regular, size: 14)
        label.textColor = AppTheme.Colors.secondaryText
        label.textAlignment = .center
        return label
    }()

    private lazy var appleButton: UIButton = {
        let button = makeSocialButton(title: "Apple арқылы кіру", imageName: "appleLogo")
        button.addTarget(self, action: #selector(appleLoginTapped), for: .touchUpInside)
        return button
    }()

    private lazy var googleButton: UIButton = {
        let button = makeSocialButton(title: "Google арқылы кіру", imageName: "googleLogo")
        button.addTarget(self, action: #selector(googleLoginTapped), for: .touchUpInside)
        return button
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
         passwordLabel, passwordTextField,
         forgotPasswordButton, loginButton,
         registrationStackView, dividerLabel,
         appleButton, googleButton].forEach { contentView.addSubview($0) }

        setupLoginButtonGradient()

        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)

        emailTextField.delegate = self
        passwordTextField.delegate = self
        emailTextField.addTarget(self, action: #selector(emailEditingChanged), for: .editingChanged)
    }

    private func setupLoginButtonGradient() {
        loginButtonGradient.colors = [
            UIColor(red: 0x7E/255.0, green: 0x2D/255.0, blue: 0xFC/255.0, alpha: 1).cgColor,
            UIColor(red: 0xB3/255.0, green: 0x76/255.0, blue: 0xF7/255.0, alpha: 1).cgColor
        ]
        loginButtonGradient.startPoint = CGPoint(x: 0, y: 0.5)
        loginButtonGradient.endPoint = CGPoint(x: 1, y: 0.5)
        loginButtonGradient.cornerRadius = 12
        loginButton.layer.insertSublayer(loginButtonGradient, at: 0)
    }

    // Создаёт UIView-обёртку с иконкой для leftView/rightView у UITextField.
    // UITextField принимает любой UIView, поэтому мы оборачиваем UIImageView
    // в контейнер нужного размера, чтобы задать padding.
    private func makeIconView(imageName: String) -> UIView {
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 48, height: 56))
        let imageView = UIImageView(image: UIImage(named: imageName))
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = AppTheme.Colors.secondaryText
        imageView.frame = CGRect(x: 16, y: 18, width: 20, height: 20)
        container.addSubview(imageView)
        return container
    }

    // Создаёт правый view для поля пароля с кнопкой показа/скрытия.
    // showPasswordButton — отдельное свойство, чтобы можно было менять иконку.
    private func makeShowPasswordView() -> UIView {
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 48, height: 56))
        showPasswordButton.frame = CGRect(x: 8, y: 16, width: 24, height: 24)
        container.addSubview(showPasswordButton)
        return container
    }

    // UIButton.Configuration — нативный API для кнопок с иконкой + текстом.
    // Система сама управляет расположением [icon][text], не нужен UIStackView вручную.
    private func makeSocialButton(title: String, imageName: String) -> UIButton {
        var config = UIButton.Configuration.plain()

        // .alwaysOriginal сохраняет оригинальные цвета (важно для Google multicolor logo)
        config.image = UIImage(named: imageName)?.withRenderingMode(.alwaysOriginal)
        config.imagePadding = 8
        config.imagePlacement = .leading

        // Шрифт и цвет текста задаём через AttributedString
        var attr = AttributedString(title)
        attr.font = UIFont.ozinshe(.semibold, size: 16)
        attr.foregroundColor = AppTheme.Colors.primaryText
        config.attributedTitle = attr

        // Фон, скругление и рамка — через UIBackgroundConfiguration
        var bg = UIBackgroundConfiguration.clear()
        bg.backgroundColor = AppTheme.Colors.socialButtonBackground
        bg.cornerRadius = 12
        bg.strokeWidth = 1.5
        bg.strokeColor = AppTheme.Colors.socialButtonBorder
        config.background = bg

        return UIButton(configuration: config)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        loginButtonGradient.frame = loginButton.bounds
    }

    // MARK: - Constraints

    private func setupConstraints() {

        // scrollView занимает весь экран (за исключением safe area — notch и home indicator)
        scrollView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }

        // contentView: edges к scrollView задаёт область прокрутки,
        // width.equalTo(scrollView) фиксирует ширину — без этого контент
        // мог бы скроллиться горизонтально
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

        emailTextField.snp.makeConstraints {
            $0.height.equalTo(56)
        }

        passwordLabel.snp.makeConstraints {
            $0.top.equalTo(emailFieldStack.snp.bottom).offset(16)
            $0.left.right.equalToSuperview().inset(24)
        }

        passwordTextField.snp.makeConstraints {
            $0.top.equalTo(passwordLabel.snp.bottom).offset(8)
            $0.left.right.equalToSuperview().inset(24)
            $0.height.equalTo(56)
        }

        forgotPasswordButton.snp.makeConstraints {
            $0.top.equalTo(passwordTextField.snp.bottom).offset(17)
            $0.right.equalToSuperview().inset(24)
        }

        loginButton.snp.makeConstraints {
            $0.top.equalTo(forgotPasswordButton.snp.bottom).offset(40)
            $0.left.right.equalToSuperview().inset(24)
            $0.height.equalTo(56)
        }

        registrationStackView.snp.makeConstraints {
            $0.top.equalTo(loginButton.snp.bottom).offset(24)
            $0.centerX.equalToSuperview()
        }

        dividerLabel.snp.makeConstraints {
            $0.top.equalTo(registrationStackView.snp.bottom).offset(40)
            $0.centerX.equalToSuperview()
        }

        appleButton.snp.makeConstraints {
            $0.top.equalTo(dividerLabel.snp.bottom).offset(16)
            $0.left.right.equalToSuperview().inset(24)
            $0.height.equalTo(52)
        }

        // bottom.equalToSuperview() на последнем элементе ОБЯЗАТЕЛЕН —
        // именно он сообщает scrollView реальную высоту контента
        googleButton.snp.makeConstraints {
            $0.top.equalTo(appleButton.snp.bottom).offset(8)
            $0.left.right.equalToSuperview().inset(24)
            $0.height.equalTo(52)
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
        // Переключаем secureTextEntry и меняем иконку
        passwordTextField.isSecureTextEntry.toggle()
        let isSecure = passwordTextField.isSecureTextEntry
        showPasswordButton.alpha = isSecure ? 1.0 : 0.5
    }

    @objc private func forgotPasswordTapped() {
        // TODO: открыть экран восстановления пароля
    }

    @objc private func loginTapped() {
        let email = emailTextField.text ?? ""
        guard validateEmail(email) else {
            showEmailError("Қате формат")
            return
        }
        hideEmailError()
        // TODO: вызов сетевого слоя
    }

    @objc private func emailEditingChanged() {
        emailErrorLabel.isHidden = true
        emailTextField.layer.borderColor = UIColor(red: 179/255, green: 118/255, blue: 247/255, alpha: 1).cgColor
    }

    @objc private func registerTapped() {
        navigationController?.pushViewController(RegistrationViewController(), animated: true)
    }

    @objc private func appleLoginTapped() {
        // TODO: реализовать Apple Sign In
    }

    @objc private func googleLoginTapped() {
        // TODO: реализовать Google Sign In
    }

    // MARK: - Validation

    private func validateEmail(_ email: String) -> Bool {
        let pattern = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let predicate = NSPredicate(format: "SELF MATCHES %@", pattern)
        return predicate.evaluate(with: email)
    }

    private func showEmailError(_ message: String) {
        emailErrorLabel.text = message
        emailErrorLabel.isHidden = false
        emailTextField.layer.borderColor = UIColor.systemRed.cgColor
    }

    private func hideEmailError() {
        emailErrorLabel.isHidden = true
    }

    // MARK: - Dark Mode

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        guard traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) else { return }
        updateBorderColors()
    }

    private func updateBorderColors() {
        let border = AppTheme.Colors.textFieldBorder.cgColor
        if !emailTextField.isFirstResponder {
            if !emailErrorLabel.isHidden {
                emailTextField.layer.borderColor = UIColor.systemRed.cgColor
            } else if emailTextField.text?.isEmpty ?? true {
                emailTextField.layer.borderColor = border
            }
        }
        if !passwordTextField.isFirstResponder && (passwordTextField.text?.isEmpty ?? true) {
            passwordTextField.layer.borderColor = border
        }
    }

    // MARK: - UITextFieldDelegate

    func textFieldDidBeginEditing(_ textField: UITextField) {
        textField.layer.borderColor = UIColor(red: 179/255, green: 118/255, blue: 247/255, alpha: 1).cgColor
        if textField == emailTextField {
            emailErrorLabel.isHidden = true
        }
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        if textField.text?.isEmpty ?? true {
            textField.layer.borderColor = AppTheme.Colors.textFieldBorder.cgColor
            if textField == emailTextField {
                emailErrorLabel.isHidden = true
            }
        } else if textField == emailTextField && !emailErrorLabel.isHidden {
            textField.layer.borderColor = UIColor.systemRed.cgColor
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
