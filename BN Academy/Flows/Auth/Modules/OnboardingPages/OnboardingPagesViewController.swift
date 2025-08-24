import UIKit

final class OnboardingPageViewController: BaseViewController {
    private lazy var items = [
        OnboardingItem(image: "onboarding1", title: "ЕНТ•КТ \nПодготовка к экзаменам", subtitle: ""),
        OnboardingItem(image: "onboarding2", title: "В сфере образования с 2014 года.", subtitle: ""),
        OnboardingItem(image: "onboarding3", title: "98% наших студентов — стипендиаты!", subtitle: ""),
        OnboardingItem(image: "onboarding4", title: "+15 000 студентов 4 школы", subtitle: "")
    ]
    
    private lazy var mainView = OnboardingPageView(items: items, delegate: self)
    
    override func loadView() {
        view = mainView
    }
}

extension OnboardingPageViewController: OnboardingPageViewDelegate {
    func didTapNextButton(in view: OnboardingPageView) {
        let registrationVC = RegisterPageViewController()
        navigationController?.pushViewController(registrationVC, animated: true)
    }
}
