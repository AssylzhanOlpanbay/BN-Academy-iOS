import SnapKit
import UIKit

protocol ForgotPasswordPageViewDelegate: AnyObject {
    func didTapSendPasswordButton(in view: ForgotPasswordPageView)
}

final class ForgotPasswordPageView: BaseView {
    private lazy var titleLabel = makeTitleLabel()
    private lazy var subtitleLabel = makeSubtitleLabel()
    private lazy var emailTextField = makeEmailTextField()
    private lazy var sendPasswordButton = makeSendPasswordButton()
    private lazy var loginTextButton = makeLoginTextButton()
    
    private weak var delegate: ForgotPasswordPageViewDelegate?
    
    init(delegate: ForgotPasswordPageViewDelegate?) {
        self.delegate = delegate
        super.init()
        
        setup()
    }
    
    @objc
    private func sendPasswordButtonDidTap() {
        delegate?.didTapSendPasswordButton(in: self)
    }
    
    private func setup() {
        [titleLabel, subtitleLabel, emailTextField, sendPasswordButton, loginTextButton].forEach { addSubview($0) }
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        let screenHeight = UIScreen.main.bounds.height
        
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(safeAreaLayoutGuide).offset(screenHeight * 0.05)
        }
        subtitleLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(screenHeight * 0.04)
            make.directionalHorizontalEdges.equalToSuperview().inset(40)
        }
        emailTextField.snp.makeConstraints { make in
            make.top.equalTo(subtitleLabel.snp.bottom).offset(screenHeight * 0.06)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        sendPasswordButton.snp.makeConstraints { make in
            make.top.equalTo(emailTextField.snp.bottom).offset(screenHeight * 0.06)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        loginTextButton.snp.makeConstraints { make in
            make.bottom.equalTo(safeAreaLayoutGuide).offset(screenHeight * -0.02)
            make.centerX.equalToSuperview()
        }
    }
    
    private func makeTitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.numberOfLines = 0
        label.text = "Забыли пароль?"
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
    
    private func makeEmailTextField() -> UITextField {
        let textField = EmailTextField()
        return textField
    }
    
    private func makeSendPasswordButton() -> UIButton {
        let button = PrimaryButton(type: .system)
        button.addTarget(self, action: #selector(sendPasswordButtonDidTap), for: .touchUpInside)
        button.setTitle("Войти", for: .normal)
        return button
    }
    
    private func makeLoginTextButton() -> UITextView {
        let textView = UITextView()
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.isSelectable = false
        textView.backgroundColor = .clear
        textView.textAlignment = .center
        textView.dataDetectorTypes = []
//        textView.delegate = self

        let fullText = "Вспомнили пароль? Войти"
        let attributedString = NSMutableAttributedString(string: fullText)

        let range = (fullText as NSString).range(of: "Войти")
        attributedString.addAttribute(.link, value: "action://register", range: range)

        attributedString.addAttribute(.font, value: UIFont.systemFont(ofSize: 15), range: NSMakeRange(0, fullText.count))
        textView.linkTextAttributes = [
            .foregroundColor: UIColor(named: "mainBlueColor") as Any
        ]

        textView.attributedText = attributedString
        return textView
    }
}
