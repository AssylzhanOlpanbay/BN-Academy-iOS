import UIKit

enum AuthProvider {
    case facebook
    case google
    case appleID
    
    var backgroundColor: UIColor {
        switch self {
        case .facebook: return UIColor.white
        case .google: return UIColor.white
        case .appleID: return UIColor.white
        }
    }
    
    var icon: UIImage? {
        switch self {
        case .facebook: return UIImage(named: "facebook_icon")
        case .google: return UIImage(named: "google_icon")
        case .appleID: return UIImage(named: "apple_icon")
        }
    }
    
    var borderColor: UIColor? {
        switch self {
        case .facebook: return UIColor(named: "enumButtonsBorderColor")
        case .google: return UIColor(named: "enumButtonsBorderColor")
        case .appleID: return UIColor(named: "enumButtonsBorderColor")
        }
    }

    var borderWidth: CGFloat {
        return 1.0
    }
}
