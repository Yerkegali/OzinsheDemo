import UIKit
import SnapKit

class OnboardingCell: UIViewController {

    var page: OnboardingPage?

    private let imageView = UIImageView()
    private let gradientLayer = CAGradientLayer()

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        configure()
    }

    private func setupUI() {
        view.backgroundColor = UIColor { t in
            t.userInterfaceStyle == .dark
                ? UIColor(red: 17/255, green: 24/255, blue: 39/255, alpha: 1)
                : .white
        }

        // IMAGE
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        view.addSubview(imageView)

        imageView.snp.makeConstraints {
            $0.top.left.right.equalToSuperview()
            $0.height.equalToSuperview().multipliedBy(0.6)
        }

        imageView.layer.addSublayer(gradientLayer)

        gradientLayer.locations = [0.55, 0.72, 0.86, 1.0]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0)
        gradientLayer.endPoint   = CGPoint(x: 0.5, y: 1.0)
        updateGradientColors()

        titleLabel.font = UIFont.ozinshe(.bold, size: 24)
        titleLabel.textColor = UIColor { t in
            t.userInterfaceStyle == .dark
                ? .white
                : UIColor(red: 17/255, green: 24/255, blue: 39/255, alpha: 1)
        }
        titleLabel.textAlignment = .center

        descriptionLabel.font = .ozinshe(.medium, size: 14)
        descriptionLabel.textAlignment = .center
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textColor = UIColor(red: 156/255, green: 163/255, blue: 175/255, alpha: 1)

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            descriptionLabel
        ])
        stack.axis = .vertical
        stack.spacing = 24

        view.addSubview(stack)

        stack.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(32)
            make.top.equalTo(imageView.snp.bottom).inset(15)
        }
        
        
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = imageView.bounds
    }

    private func updateGradientColors() {
        let bg = traitCollection.userInterfaceStyle == .dark
            ? UIColor(red: 17/255, green: 24/255, blue: 39/255, alpha: 1)
            : .white
        gradientLayer.colors = [
            bg.withAlphaComponent(0).cgColor,
            bg.withAlphaComponent(0.35).cgColor,
            bg.withAlphaComponent(0.80).cgColor,
            bg.cgColor
        ]
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        guard traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) else { return }
        updateGradientColors()
    }

    private func configure() {
        guard let page else { return }

        imageView.image = UIImage(named: page.image)
        titleLabel.text = page.title
        descriptionLabel.text = page.description
    }
}
