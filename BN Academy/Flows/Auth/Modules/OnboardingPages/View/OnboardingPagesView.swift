import UIKit
import SnapKit

protocol OnboardingPageViewDelegate: AnyObject {
    func didTapNextButton(in view: OnboardingPageView)
}

final class OnboardingPageView: BaseView {
    private let items: [OnboardingItem]
    weak var delegate: OnboardingPageViewDelegate?
    
    private lazy var collectionView: UICollectionView = makeCollectionView()
    private lazy var pageControl: UIPageControl = makePageControl()
    private lazy var nextButton: UIButton = makeNextButton()
    
    init(items: [OnboardingItem], delegate: OnboardingPageViewDelegate?) {
        self.items = items
        self.delegate = delegate
        super.init()
        setup()
    }
    
    private func setup() {
        [collectionView, pageControl, nextButton].forEach { addSubview($0) }
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        let screenWidth = UIScreen.main.bounds.width
        let screenHeight = UIScreen.main.bounds.height
        
        collectionView.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
            make.bottom.equalTo(pageControl.snp.top).offset(-10)
        }
        pageControl.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(nextButton.snp.top).offset(-10)
        }
        nextButton.snp.makeConstraints { make in
            make.height.equalTo(50)
            make.width.equalTo(200)
            make.centerX.equalToSuperview()
            make.bottom.equalTo(safeAreaLayoutGuide).offset(-10)
        }
    }
    
    private func makeCollectionView() -> UICollectionView {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.isPagingEnabled = true
        cv.showsHorizontalScrollIndicator = false
        cv.delegate = self
        cv.dataSource = self
        cv.register(OnboardingCell.self, forCellWithReuseIdentifier: OnboardingCell.identifier)
        return cv
    }
    
    private func makePageControl() -> UIPageControl {
        let pc = UIPageControl()
        pc.numberOfPages = items.count
        pc.pageIndicatorTintColor = .lightGray
        pc.currentPageIndicatorTintColor = .mainBlue
        return pc
    }
    
    private func makeNextButton() -> UIButton {
        let button = PrimaryButton(type: .system)
        button.setTitle("Далее", for: .normal)
        button.isHidden = true
        button.addTarget(self, action: #selector(nextTapped), for: .touchUpInside)
        return button
    }
    
    @objc private func nextTapped() {
        delegate?.didTapNextButton(in: self)
    }
}

extension OnboardingPageView: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: OnboardingCell.identifier, for: indexPath) as! OnboardingCell
        cell.configure(with: items[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return collectionView.frame.size
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageIndex = Int(round(scrollView.contentOffset.x / bounds.width))
        pageControl.currentPage = pageIndex
        nextButton.isHidden = pageIndex != items.count - 1
    }
}
