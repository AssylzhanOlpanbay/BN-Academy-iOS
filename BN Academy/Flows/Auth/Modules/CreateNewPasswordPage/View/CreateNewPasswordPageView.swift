import SnapKit
import UIKit

protocol CreateNewPasswordPageViewDelegate: AnyObject {
    func didTapContinueButton(in view: CreateNewPasswordPageView)
}

final class CreateNewPasswordPageView: BaseView {
    private lazy var titleLabel = makeTitleLabel()
    private lazy var subtitleLabel = makeSubtitleLabel()
    private lazy var textFieldsStackView = makeTextFieldsStackView()
    private lazy var newPasswordTextField = makeNewPasswordTextField()
    private lazy var confirmPasswordTextField = makeConfirmPasswordTextField()
    private lazy var continueButton = makeContinueButton()
    
    private weak var delegate: CreateNewPasswordPageViewDelegate?
    
    init(delegate: CreateNewPasswordPageViewDelegate?) {
        self.delegate = delegate
        super.init()
        
        setup()
    }
    
    @objc
    private func continueButtonDidTap() {
        delegate?.didTapContinueButton(in: self)
    }
    
    private func setup() {
        [titleLabel, subtitleLabel, textFieldsStackView, continueButton].forEach { addSubview($0) }
        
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
        continueButton.snp.makeConstraints { make in
            make.top.equalTo(textFieldsStackView.snp.bottom).offset(screenHeight * 0.06)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
    }
    
    
    private func makeTitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.numberOfLines = 0
        label.text = "Создайте новый \nпароль"
        label.textAlignment = .center
        label.textColor = UIColor(.black)
        return label
    }
    
    private func makeSubtitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .light)
        label.numberOfLines = 0
        label.text = "Ваш пароль должен быть не менее 8 символов"
        label.textAlignment = .center
        label.textColor = UIColor(named: "grayTextColor")
        return label
    }
    
    private func makeTextFieldsStackView() -> UIStackView {
        let stackView = UIStackView(
            arrangedSubviews: [newPasswordTextField, confirmPasswordTextField]
        )
        stackView.axis = .vertical
        stackView.spacing = 16
        return stackView
    }
    
    private func makeNewPasswordTextField() -> UITextField {
        let textField = PasswordTextField()
        return textField
    }
    
    private func makeConfirmPasswordTextField() -> UITextField {
        let textField = PasswordTextField()
        textField.placeholder = "Подтвердите пароль"
        return textField
    }
    
    private func makeContinueButton() -> UIButton {
        let button = PrimaryButton(type: .system)
        button.addTarget(self, action: #selector(continueButtonDidTap), for: .touchUpInside)
        button.setTitle("Продолжить", for: .normal)
        return button
    }
}
