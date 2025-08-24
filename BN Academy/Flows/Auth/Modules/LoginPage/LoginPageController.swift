import UIKit

final class LoginPageController: BaseViewController {
    private lazy var mainView = LoginPageView(delegate: self)
    override func loadView() {
        view = mainView
    }
}

extension LoginPageController: LoginPageViewDelegate {
    func didTapPrimaryButton(in view: LoginPageView) {
        // Navigation
    }
    
    func didTapSecondaryButton(in view: LoginPageView) {
        // Navigation
    }
    
    func didTapForgotPassword(in view: LoginPageView) {
        //
    }
}
