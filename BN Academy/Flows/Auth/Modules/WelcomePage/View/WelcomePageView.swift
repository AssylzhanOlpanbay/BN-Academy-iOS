import SnapKit
import UIKit

// MARK: - WelcomePageViewDelegate

protocol WelcomePageViewDelegate: AnyObject {
    func didTapPrimaryButton(in view: WelcomePageView)
    func didTapSecondaryButton(in view: WelcomePageView)
}

// MARK: - WelcomePageView

final class WelcomePageView: BaseView {
    private lazy var logoImageView = makeLogoImageView()
    private lazy var titleLabel = makeTitleLabel()
    private lazy var subtitleLabel = makeSubtitleLabel()
    private lazy var butttonsStackView = makeButtonsStackView()
    private lazy var primaryButton = makePrimaryButton()
    private lazy var secondaryButton = makeSecondaryButton()
    
    private weak var delegate: WelcomePageViewDelegate?
    
    init(delegate: WelcomePageViewDelegate?) {
        self.delegate = delegate
        super.init()
        
        setup()
    }
    
    @objc
    private func primaryButtonDidTap() {
        delegate?.didTapPrimaryButton(in: self)
    }
    
    @objc
    private func secondaryButtonDidTap() {
        delegate?.didTapSecondaryButton(in: self)
    }
    
    private func setup() {
        [logoImageView, titleLabel, subtitleLabel, butttonsStackView].forEach { addSubview($0) }
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        let screenWidth = UIScreen.main.bounds.width
        let screenHeight = UIScreen.main.bounds.height
        let size = screenWidth * 0.5

        let topLogoOffset = screenHeight * 0.05
        let titleOffset = screenHeight * 0.16
        let bottomOffset = screenHeight * -0.05
        
        logoImageView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(safeAreaLayoutGuide).offset(topLogoOffset)
            make.size.equalTo(size)
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(logoImageView.snp.bottom).offset(titleOffset)
            make.directionalHorizontalEdges.equalToSuperview().inset(16)
//            make.width.equalTo(screenWidth * 0.15)
        }
        subtitleLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(20)
            make.directionalHorizontalEdges.equalToSuperview().inset(58)
//            make.width.equalTo(screenWidth * 0.15)
        }
        butttonsStackView.snp.makeConstraints { make in
            make.directionalHorizontalEdges.equalToSuperview().inset(18)
            make.bottom.equalTo(safeAreaLayoutGuide).offset(bottomOffset)
        }
        [primaryButton, secondaryButton].forEach {
            $0.snp.makeConstraints { make in
                make.height.equalTo(UIScreen.main.bounds.height < 700 ? 44 : 56)
            }
        }
    }
    
    private func makeLogoImageView() -> UIImageView {
        let imageView = UIImageView(image: UIImage(named: "Logo"))
        imageView.contentMode = .scaleAspectFit
        return imageView
    }
    
    private func makeTitleLabel() -> UILabel {
        let label = UILabel()
        label.font = UIFont(name: "TT Norms Pro Serif Trial Bold", size: 30)
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.numberOfLines = 0
        label.text = "Добро пожаловать в BN Academy!"
        label.textAlignment = .center
        label.textColor = .black
        return label
    }
    
    private func makeSubtitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.numberOfLines = 0
        label.text = "Войдите чтобы продолжить работу на платформе"
        label.textAlignment = .center
        label.textColor = .black
        return label
    }
    
    private func makeButtonsStackView() -> UIStackView {
        let stackView = UIStackView(
            arrangedSubviews: [primaryButton, secondaryButton]
        )
        stackView.axis = .vertical
        stackView.spacing = 16
        return stackView
    }
    
    private func makePrimaryButton() -> UIButton {
        let button = PrimaryButton(type: .system)
        button.addTarget(self, action: #selector(primaryButtonDidTap), for: .touchUpInside)
        button.setTitle("Войти", for: .normal)
        return button
    }
    
    private func makeSecondaryButton() -> UIButton {
        let button = SecondaryButton(type: .system)
        button.addTarget(self, action: #selector(secondaryButtonDidTap), for: .touchUpInside)
        button.setTitle("Регистрация", for: .normal)
        return button
    }
}
