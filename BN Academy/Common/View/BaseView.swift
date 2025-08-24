import UIKit

open class BaseView: UIView {
    init() {
        super.init(frame: .zero)
        
        backgroundColor = .white
    }
    
    @available(*, unavailable)
    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
