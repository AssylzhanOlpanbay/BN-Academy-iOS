import UIKit

final class CreateNewPasswordPageViewController: BaseViewController {
    private lazy var mainView = CreateNewPasswordPageView(delegate: self)
    override func loadView() {
        view = mainView
    }
}

extension CreateNewPasswordPageViewController: CreateNewPasswordPageViewDelegate {
    func didTapContinueButton(in view: CreateNewPasswordPageView) {
        // Navigation
    }
}

