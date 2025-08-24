import UIKit

final class PrimaryButton: BaseButton {
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setup()
    }
    
    private func setup() {
        backgroundColor = UIColor(named: "mainBlueColor")
        layer.cornerRadius = 10
        setTitleColor(.white, for: .normal)
    }
}
