import UIKit

final class EmailTextField: BaseTextField {
    override init() {
        super.init()
        
        setup()
    }
    
    private func setup() {
        placeholder = "Почта"
        keyboardType = .emailAddress
    }
}
