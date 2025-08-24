import UIKit

final class ForgotPasswordPageViewController: BaseViewController {
    private lazy var mainView = ForgotPasswordPageView(delegate: self)
    override func loadView() {
        view = mainView
    }
}

extension ForgotPasswordPageViewController: ForgotPasswordPageViewDelegate {
    func didTapSendPasswordButton(in view: ForgotPasswordPageView) {
        // Navigation
    }
}
