import SnapKit
import UIKit

final class WelcomePageViewController: BaseViewController {
    private lazy var mainView = WelcomePageView(delegate: self)
    
    override func loadView() {
        view = mainView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        navigationItem.backButtonTitle = "Назад"
    }
}

extension WelcomePageViewController: WelcomePageViewDelegate {
    func didTapPrimaryButton(in view: WelcomePageView) {
        let loginVC = LoginPageController()
        navigationController?.pushViewController(loginVC, animated: true)
    }
        
    func didTapSecondaryButton(in view: WelcomePageView) {
        let registrationVC = RegisterPageViewController()
        navigationController?.pushViewController(registrationVC, animated: true)
    }
}
