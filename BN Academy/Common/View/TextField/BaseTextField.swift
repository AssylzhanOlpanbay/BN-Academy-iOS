import UIKit

class BaseTextField: UITextField {
    override public var intrinsicContentSize: CGSize {
        CGSize(width: super.intrinsicContentSize.width, height: 56)
    }
    
    init() {
        super.init(frame: .zero)
        
        setup()
    }
    
    override func leftViewRect(forBounds bounds: CGRect) -> CGRect {
        CGRect(
            origin: .zero,
            size: CGSize(width: 16, height: bounds.height)
        )
    }
    
    override func rightViewRect(forBounds bounds: CGRect) -> CGRect {
        CGRect(
            origin: CGPoint(x: bounds.width - 16, y: .zero),
            size: CGSize(width: 16, height: bounds.height)
        )
    }
        
    @available(*, unavailable)
    public required init?(coder: NSCoder) {
        nil
    }
    
    private func setup() {
        autocorrectionType = .no
        clipsToBounds = true
        layer.backgroundColor = UIColor(named: "backgroundColorTextField")?.cgColor
        layer.borderColor = UIColor(named: "borderColorTextField")?.cgColor
        layer.borderWidth = 1
        layer.cornerRadius = 10
        leftView = UIView()
        leftViewMode = .always
        rightView = UIView()
        rightViewMode = .always
        textAlignment = .left
        tintColor = UIColor(named: "tintTextColorTextField")
    }
}
