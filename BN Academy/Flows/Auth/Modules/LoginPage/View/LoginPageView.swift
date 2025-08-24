import SnapKit
import UIKit

protocol LoginPageViewDelegate: AnyObject {
    func didTapPrimaryButton(in view: LoginPageView)
    func didTapSecondaryButton(in view: LoginPageView)
    func didTapForgotPassword(in view: LoginPageView)
}

final class LoginPageView: BaseView, UITextViewDelegate {
    private lazy var titleLabel = makeTitleLabel()
    private lazy var subtitleLabel = makeSubtitleLabel()
    private lazy var textFieldsStackView = makeTextFieldsStackView()
    private lazy var emailTextField = makeEmailTextField()
    private lazy var passwordTextField = makePasswordTextField()
    private lazy var forgotPasswordTextButton = makeForgotPasswordTextButton()
    private lazy var primaryButton = makePrimaryButton()
    private lazy var helpWithStackView = makeHelpWithStackView()
    private lazy var lineLeft = makeLineLeftUIView()
    private lazy var helpWithLabel = makeHelpWithLabel()
    private lazy var lineRight = makeLineRightUIView()
    private lazy var loginButtonsStackView = makeLoginButtonsStackView()
    private lazy var registrationText = makeRegistrationTextView()
    
    private weak var delegate: LoginPageViewDelegate?
    
    init(delegate: LoginPageViewDelegate?) {
        self.delegate = delegate
        super.init()
        
        setup()
    }
    
    @objc
    private func primaryButtonDidTap() {
        delegate?.didTapPrimaryButton(in: self)
    }
    
    @objc
    private func secondaryButtonDidTap() {
        delegate?.didTapSecondaryButton(in: self)
    }
    
    @objc
    private func forgotPasswordButtonDidTap() {
        delegate?.didTapForgotPassword(in: self)
    }
    
    private func setup() {
        [titleLabel, subtitleLabel, textFieldsStackView, forgotPasswordTextButton, primaryButton, helpWithStackView, loginButtonsStackView, registrationText].forEach { addSubview($0) }
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        let screenWidth = UIScreen.main.bounds.width
        let screenHeight = UIScreen.main.bounds.height
        
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(safeAreaLayoutGuide).offset(screenHeight * 0.05)
        }
        subtitleLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(screenHeight * 0.04)
            make.directionalHorizontalEdges.equalToSuperview().inset(40)
        }
        textFieldsStackView.snp.makeConstraints { make in
            make.top.equalTo(subtitleLabel.snp.bottom).offset(screenHeight * 0.06)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        forgotPasswordTextButton.snp.makeConstraints{ make in
            make.top.equalTo(textFieldsStackView.snp.bottom).offset(screenHeight * 0.02)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        primaryButton.snp.makeConstraints { make in
            make.top.equalTo(forgotPasswordTextButton.snp.bottom).offset(screenHeight * 0.06)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        helpWithStackView.snp.makeConstraints { make in
            make.top.equalTo(primaryButton.snp.bottom).offset(screenHeight * 0.05)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        loginButtonsStackView.snp.makeConstraints { make in
            make.top.equalTo(helpWithStackView.snp.bottom).offset(screenHeight * 0.05)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        registrationText.snp.makeConstraints { make in
            make.top.equalTo(loginButtonsStackView.snp.bottom).offset(screenHeight * 0.08)
            make.centerX.equalToSuperview()
        }
    }
    
    private func makeTitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.numberOfLines = 0
        label.text = "Вход"
        label.textAlignment = .center
        label.textColor = UIColor(.black)
        return label
    }
    
    private func makeSubtitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .light)
        label.numberOfLines = 0
        label.text = "Введите адрес электронной почты, указанный при регистрации"
        label.textAlignment = .center
        label.textColor = UIColor(named: "grayTextColor")
        return label
    }
    
    private func makeTextFieldsStackView() -> UIStackView {
        let stackView = UIStackView(
            arrangedSubviews: [emailTextField, passwordTextField]
        )
        stackView.axis = .vertical
        stackView.spacing = 16
        return stackView
    }
    
    private func makeEmailTextField() -> UITextField {
        let textField = EmailTextField()
        return textField
    }
    
    private func makePasswordTextField() -> UITextField {
        let textField = PasswordTextField()
        return textField
    }
    
    private func makeForgotPasswordTextButton() -> UIButton {
        let textButton = UIButton(type: .system)
        textButton.setTitle("Забыли пароль?", for: .normal)
        textButton.setTitleColor(UIColor(named: "forgotPasswordButtonColor"), for: .normal)
        textButton.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        textButton.contentHorizontalAlignment = .right
        textButton.addTarget(self, action: #selector(forgotPasswordButtonDidTap), for: .touchUpInside)
        return textButton
    }
    
    private func makePrimaryButton() -> UIButton {
        let button = PrimaryButton(type: .system)
        button.addTarget(self, action: #selector(primaryButtonDidTap), for: .touchUpInside)
        button.setTitle("Войти", for: .normal)
        return button
    }
    
    private func makeHelpWithStackView() -> UIStackView {
        let stackView = UIStackView(arrangedSubviews: [lineLeft, helpWithLabel, lineRight])
        stackView.axis = .horizontal
        stackView.spacing = 4
        stackView.alignment = .center
        stackView.distribution = .fillEqually
        return stackView
    }
    
    private func makeLineLeftUIView() -> UIView {
        let lineLeft = UIView()
        lineLeft.backgroundColor = UIColor(named: "linesColor")
        lineLeft.snp.makeConstraints { make in
            make.height.equalTo(1)
        }
        return lineLeft
    }
    
    private func makeHelpWithLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .bold)
        label.numberOfLines = 0
        label.text = "Войти с помощью"
        label.textAlignment = .center
        label.textColor = UIColor(named: "forgotPasswordButtonColor")
        return label
    }
    
    private func makeLineRightUIView() -> UIView {
        let lineRight = UIView()
        lineRight.backgroundColor = UIColor(named: "linesColor")
        lineRight.snp.makeConstraints { make in
            make.height.equalTo(1)
        }
        return lineRight
    }
    
    private func makeLoginButtonsStackView() -> UIStackView {
        let facebookButton = makeSocialButton(for: .facebook)
        let googleButton = makeSocialButton(for: .google)
        let appleButton = makeSocialButton(for: .appleID)

        let stackView = UIStackView(arrangedSubviews: [facebookButton, googleButton, appleButton])
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .fillEqually
        stackView.spacing = 16
        return stackView
    }
    
    private func makeSocialButton(for provider: AuthProvider) -> UIButton {
        let button = UIButton(type: .system)
        button.backgroundColor = provider.backgroundColor
        button.layer.cornerRadius = 8
        button.layer.borderColor = provider.borderColor?.cgColor
        button.layer.borderWidth = 1

        if let icon = provider.icon {
            button.setImage(icon.withRenderingMode(.alwaysOriginal), for: .normal)
            button.imageView?.contentMode = .scaleAspectFit
            button.semanticContentAttribute = .forceLeftToRight
        }

        button.heightAnchor.constraint(equalToConstant: 50).isActive = true
        return button
    }
    
    private func makeRegistrationTextView() -> UITextView {
        let textView = UITextView()
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.isSelectable = false
        textView.backgroundColor = .clear
        textView.textAlignment = .center
        textView.dataDetectorTypes = []
        textView.delegate = self

        let fullText = "У вас нет аккаунта? Зарегистрироваться"
        let attributedString = NSMutableAttributedString(string: fullText)

        let range = (fullText as NSString).range(of: "Зарегистрироваться")
        attributedString.addAttribute(.link, value: "action://register", range: range)

        attributedString.addAttribute(.font, value: UIFont.systemFont(ofSize: 15), range: NSMakeRange(0, fullText.count))
        textView.linkTextAttributes = [
            .foregroundColor: UIColor(named: "mainBlueColor") as Any
        ]

        textView.attributedText = attributedString
        return textView
    }

}

extension LoginPageView {
    func textView(_ textView: UITextView,
                  shouldInteractWith URL: URL,
                  in characterRange: NSRange,
                  interaction: UITextItemInteraction) -> Bool {
        if URL.absoluteString == "action://register" {
            delegate?.didTapSecondaryButton(in: self)
            return false
        }
        return true
    }
}
