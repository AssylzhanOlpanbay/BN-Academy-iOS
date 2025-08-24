import UIKit

open class BaseButton: UIButton {
    override public var intrinsicContentSize: CGSize {
        let screenWidth = UIScreen.main.bounds.width
        let height: CGFloat

        switch screenWidth {
        case ..<375: height = 44        
        case 375..<430: height = 56
        default: height = 60
        }

        return CGSize(width: super.intrinsicContentSize.width, height: height)
    }
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    @available(*, unavailable)
    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
