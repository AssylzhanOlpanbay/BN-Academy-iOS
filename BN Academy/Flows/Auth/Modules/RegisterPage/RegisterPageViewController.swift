import UIKit

final class RegisterPageViewController: BaseViewController {
    private lazy var mainView = RegisterPageView(delegate: self)
    override func loadView() {
        view = mainView
    }
}

extension RegisterPageViewController: RegisterPageViewDelegate {
    func didTapRegisterButton(in view: RegisterPageView) {
        // Navigation
    }
}
