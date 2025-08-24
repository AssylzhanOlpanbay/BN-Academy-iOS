import UIKit

final class MainPageViewController: BaseViewController {
    private lazy var mainView = MainPageView()
    override func loadView() {
        view = mainView
    }
}


