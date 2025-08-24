import SnapKit
import UIKit

final class MainPageView: BaseView {
//    private lazy var profilePhoto = makeProfilePhoto()
    private lazy var titleLabel = makeTitleLabel()
    
    override init() {
        super.init()
        
        setup()
    }
    
    private func setup() {
        [titleLabel].forEach { addSubview($0) }
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        let screenWidth = UIScreen.main.bounds.width
        let screenHeight = UIScreen.main.bounds.height
        
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(safeAreaLayoutGuide).offset(screenHeight * 0.1)
        }
    }
    
    private func makeTitleLabel() -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.numberOfLines = 0
        label.text = "BN ACADEMY SCHOOL"
        label.textAlignment = .center
        label.textColor = UIColor(.mainBlue)
        label.layer.shadowColor = UIColor.mainBlue.cgColor
        label.layer.shadowOffset = CGSize(width: 2, height: 2)
        label.layer.shadowOpacity = 0.5
        label.layer.shadowRadius = 10
        return label
    }
}
