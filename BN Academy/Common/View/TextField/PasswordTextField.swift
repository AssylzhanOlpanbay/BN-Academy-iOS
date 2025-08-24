import SnapKit
import UIKit

final class PasswordTextField: BaseTextField {
    private lazy var toggleButton = makeToggleButton()
    
    override init() {
        super.init()
        
        setup()
    }
    
    override func rightViewRect(forBounds bounds: CGRect) -> CGRect {
        CGRect(
            origin: CGPoint(x: bounds.width - 56, y: .zero),
            size: CGSize(width: 56, height: bounds.height)
        )
    }
    
    @objc
    private func toggleButtonDidTap() {
        toggleButton.isSelected.toggle()
        isSecureTextEntry = !toggleButton.isSelected
    }
    
    private func setup() {
        placeholder = "Пароль"
        keyboardType = .default
        isSecureTextEntry = true
        let view = UIView()
        view.isUserInteractionEnabled = false
        rightView = view
        
        addSubview(toggleButton)
        toggleButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.trailing.equalToSuperview().offset(-16)
            make.size.equalTo(24)
        }
    }
    
    
    
    private func makeToggleButton() -> UIButton {
        let button = UIButton()
        button.addTarget(self, action: #selector(toggleButtonDidTap), for: .touchUpInside)
        button.setImage(UIImage(named: "toggleEyeButton"), for: .normal)
        button.setImage(UIImage(named: "toggleEyeSlashButton"), for: .selected)
        return button
    }
}
