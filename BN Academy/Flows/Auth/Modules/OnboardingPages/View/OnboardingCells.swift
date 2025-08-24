import UIKit
import SnapKit

struct OnboardingItem {
    let image: String
    let title: String
    let subtitle: String
}

final class OnboardingCell: UICollectionViewCell {
    static let identifier = "OnboardingCell"
    
    private let imageView = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        imageView.contentMode = .center
        titleLabel.font = .boldSystemFont(ofSize: 20)
        titleLabel.textAlignment = .center
        subtitleLabel.font = .systemFont(ofSize: 16)
        subtitleLabel.textAlignment = .center
        subtitleLabel.numberOfLines = 0
        
        let stack = UIStackView(arrangedSubviews: [imageView, titleLabel, subtitleLabel])
        stack.axis = .vertical
//        stack.spacing = -100
        stack.alignment = .center
        
        contentView.addSubview(stack)
        
        let screenWidth = UIScreen.main.bounds.width
        let screenHeight = UIScreen.main.bounds.height
        stack.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(20)
        }
        
        imageView.snp.makeConstraints { make in
            make.height.equalTo(screenHeight * 1)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with item: OnboardingItem) {
        imageView.image = UIImage(named: item.image)
        titleLabel.text = item.title
        subtitleLabel.text = item.subtitle
    }
}
