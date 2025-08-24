import UIKit

final class VerificationPageViewController: BaseViewController {
    private lazy var mainView = VerificationPageView(delegate: self)
    override func loadView() {
        view = mainView
    }
}

extension VerificationPageViewController: VerificationPageViewDelegate {
    func didTapContinueButton(in view: VerificationPageView) {
        // Navigation
    }
}
