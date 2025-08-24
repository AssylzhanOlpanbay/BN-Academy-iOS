import SnapKit
import UIKit

protocol RegisterPageViewDelegate: AnyObject {
    func didTapRegisterButton(in view: RegisterPageView)
}

final class RegisterPageView: BaseView {
    private lazy var titleLabel = makeTitleLabel()
    private lazy var subtitleLabel = makeSubtitleLabel()
    private lazy var textFieldsStackView = makeTextFieldsStackView()
    private lazy var nameTextField = makeNameTextField()
    private lazy var emailTextField = makeEmailTextField()
    private lazy var passwordTextField = makePasswordTextField()
    private lazy var submitPasswordTextField = makeSubmitPasswordTextField()
    private lazy var registerButton = makeRegisterButton()
    private lazy var helpWithStackView = makeHelpWithStackView()
    private lazy var lineLeft = makeLineLeftUIView()
    private lazy var helpWithLabel = makeHelpWithLabel()
    private lazy var lineRight = makeLineRightUIView()
    private lazy var loginButtonsStackView = makeLoginButtonsStackView()
    
    private weak var delegate: RegisterPageViewDelegate?
    
    init(delegate: RegisterPageViewDelegate?) {
        self.delegate = delegate
        super.init()
        
        setup()
    }
    
    @objc
    private func registerButtonDidTap() {
        delegate?.didTapRegisterButton(in: self)
    }
    
    private func setup() {
        [titleLabel, subtitleLabel, textFieldsStackView, registerButton, helpWithStackView, loginButtonsStackView].forEach { addSubview($0) }
        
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
        registerButton.snp.makeConstraints { make in
            make.top.equalTo(textFieldsStackView.snp.bottom).offset(screenHeight * 0.06)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        helpWithStackView.snp.makeConstraints { make in
            make.top.equalTo(registerButton.snp.bottom).offset(screenHeight * 0.05)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        loginButtonsStackView.snp.makeConstraints { make in
            make.top.equalTo(helpWithStackView.snp.bottom).offset(screenHeight * 0.04)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
    }
    
    private func makeTitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.numberOfLines = 0
        label.text = "Регистрация"
        label.textAlignment = .center
        label.textColor = UIColor(.black)
        return label
    }
    
    private func makeSubtitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .light)
        label.numberOfLines = 0
        label.text = "Введите адрес электронной \nпочты"
        label.textAlignment = .center
        label.textColor = UIColor(named: "grayTextColor")
        return label
    }
    
    private func makeTextFieldsStackView() -> UIStackView {
        let stackView = UIStackView(
            arrangedSubviews: [nameTextField, emailTextField, passwordTextField, submitPasswordTextField]
        )
        stackView.axis = .vertical
        stackView.spacing = 16
        return stackView
    }
    
    private func makeNameTextField() -> UITextField {
        let textField = BaseTextField()
        textField.placeholder = "Имя"
        textField.keyboardType = .default
        return textField
    }
    
    private func makeEmailTextField() -> UITextField {
        let textField = EmailTextField()
        return textField
    }
    
    private func makePasswordTextField() -> UITextField {
        let textField = PasswordTextField()
        return textField
    }
    
    private func makeSubmitPasswordTextField() -> UITextField {
        let textField = PasswordTextField()
        textField.placeholder = "Подтвердите пароль"
        return textField
    }
    
    private func makeRegisterButton() -> UIButton {
        let button = PrimaryButton(type: .system)
        button.addTarget(self, action: #selector(registerButtonDidTap), for: .touchUpInside)
        button.setTitle("Зарегистрироваться", for: .normal)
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
}
