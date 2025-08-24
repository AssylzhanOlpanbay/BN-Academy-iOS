import UIKit

final class SecondaryButton: BaseButton {
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setup()
    }
    
    private func setup() {
        backgroundColor = .white
        layer.borderColor = UIColor(named: "mainBlueColor")?.cgColor
        layer.borderWidth = 1
        layer.cornerRadius = 10
        setTitleColor(UIColor(named: "mainBlueColor"), for: .normal)
    }
}
