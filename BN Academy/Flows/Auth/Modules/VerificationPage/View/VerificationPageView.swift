import SnapKit
import UIKit

protocol VerificationPageViewDelegate: AnyObject {
    func didTapContinueButton(in view: VerificationPageView)
}

final class VerificationPageView: BaseView, UITextFieldDelegate {
    private lazy var titleLabel = makeTitleLabel()
    private lazy var subtitleLabel = makeSubtitleLabel()
    private lazy var codesTextFieldsStackView = makeCodesTextFieldsStackView()
    private lazy var codeTextFields: [UITextField] = {
        return (0..<4).map { _ in makeDigitTextField()}
    }()
    private lazy var continueButton = makeContinueButton()
    private lazy var repeatTextView = makeRepeatTextView()
    
    private weak var delegate: VerificationPageViewDelegate?
    
    init(delegate: VerificationPageViewDelegate?) {
        self.delegate = delegate
        super.init()
        
        setup()
    }
    
    @objc
    private func continueButtonDidTap() {
        delegate?.didTapContinueButton(in: self)
    }
    
    private func setup() {
        [titleLabel, subtitleLabel, codesTextFieldsStackView, continueButton, repeatTextView].forEach { addSubview($0) }
        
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
        codesTextFieldsStackView.snp.makeConstraints { make in
            make.top.equalTo(subtitleLabel.snp.bottom).offset(screenHeight * 0.06)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        continueButton.snp.makeConstraints { make in
            make.top.equalTo(codesTextFieldsStackView.snp.bottom).offset(screenHeight * 0.06)
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
        }
        repeatTextView.snp.makeConstraints { make in
            make.bottom.equalTo(safeAreaLayoutGuide).offset(screenHeight * -0.02)
            make.centerX.equalToSuperview()
        }
    }
    
    private func makeTitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.numberOfLines = 0
        label.text = "Верификация"
        label.textAlignment = .center
        label.textColor = UIColor(.black)
        return label
    }
    
    private func makeSubtitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .light)
        label.numberOfLines = 0
        label.text = "Мы отправили код на почту example@gmail.com"
        label.textAlignment = .center
        label.textColor = UIColor(named: "grayTextColor")
        return label
    }
    
    private func makeCodesTextFieldsStackView() -> UIStackView {
        let stackView = UIStackView(arrangedSubviews: codeTextFields)
        stackView.axis = .horizontal
        stackView.spacing = 16
        stackView.alignment = .center
        stackView.distribution = .equalSpacing
        return stackView
    }
    
    private func makeDigitTextField() -> UITextField {
        let textField = UITextField()
        textField.borderStyle = .roundedRect
        textField.textAlignment = .center
        textField.keyboardType = .numberPad
        textField.font = UIFont.systemFont(ofSize: 28, weight: .medium)
        textField.delegate = self
        textField.layer.cornerRadius = 8
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.lightGray.cgColor
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.widthAnchor.constraint(equalToConstant: 80).isActive = true
        textField.heightAnchor.constraint(equalToConstant: 70).isActive = true
        return textField
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            
        // Удаление символа
        if string.isEmpty {
            textField.text = ""
            return false
        }
            
        // Только цифры
        guard CharacterSet.decimalDigits.isSuperset(of: CharacterSet(charactersIn: string)) else {
            return false
        }

        // Вводим только одну цифру
        textField.text = string
            
        // Переход к следующему
        if let index = codeTextFields.firstIndex(of: textField), index < codeTextFields.count - 1 {
            codeTextFields[index + 1].becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }

        return false
    }
    
    private func makeContinueButton() -> UIButton {
        let button = PrimaryButton(type: .system)
        button.addTarget(self, action: #selector(continueButtonDidTap), for: .touchUpInside)
        button.setTitle("Продолжить", for: .normal)
        return button
    }
    
    private func makeRepeatTextView() -> UITextView {
        let textView = UITextView()
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.isSelectable = false
        textView.backgroundColor = .clear
        textView.textAlignment = .center
        textView.dataDetectorTypes = []
//        textView.delegate = self

        let fullText = "Не получили код? Отправить повторно"
        let attributedString = NSMutableAttributedString(string: fullText)

        let range = (fullText as NSString).range(of: "Отправить повторно")
        attributedString.addAttribute(.link, value: "action://register", range: range)

        attributedString.addAttribute(.font, value: UIFont.systemFont(ofSize: 15), range: NSMakeRange(0, fullText.count))
        textView.linkTextAttributes = [
            .foregroundColor: UIColor(named: "mainBlueColor") as Any
        ]

        textView.attributedText = attributedString
        return textView
    }
}
