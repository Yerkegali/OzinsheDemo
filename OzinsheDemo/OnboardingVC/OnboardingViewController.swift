//
//  OnboardingViewController.swift
//  OzinsheDemo
//
//  Created by Yerkegali Abubakirov on 21.04.2026.
//

import UIKit
import SnapKit

class OnboardingViewController: UIPageViewController {
    
    var onFinish: (() -> Void)?
    
    // MARK: - Data
    
    private let pages: [OnboardingPage] = [
        .init(image: "onboard1", title: "ÖZINŞE-ге қош келдің!", description: "Фильмдер, телехикаялар, ситкомдар, анимациялық жобалар, телебағдарламалар мен реалити-шоулар, аниме және тағы басқалары"),
        .init(image: "onboard2", title: "ÖZINŞE-ге қош келдің!", description: "Кез келген құрылғыдан қара\nСүйікті фильміңді  қосымша төлемсіз телефоннан, планшеттен, ноутбуктан қара"),
        .init(image: "onboard3", title: "ÖZINŞE-ге қош келдің!", description: "Тіркелу оңай. Қазір тіркел де қалаған фильміңе қол жеткіз")
    ]

    private var controllers: [OnboardingCell] = []
    private var isFinishing = false

    // MARK: - UI

    private let pageControl = CustomPageControl()
    private let nextButton = UIButton(type: .custom)
    private let nextButtonGradient = CAGradientLayer()
    private let skipButton = UIButton(type: .system)

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        setupControllers()
        setupUI()

        dataSource = self
        delegate = self

        setViewControllers([controllers[0]], direction: .forward, animated: false)
        
        updateUI(for: 0)
    }

    // MARK: - Setup

    private func setupControllers() {
        controllers = pages.map {
            let vc = OnboardingCell()
            vc.page = $0
            return vc
        }
    }

    private func setupUI() {
        view.backgroundColor = UIColor(red: 17/255, green: 24/255, blue: 39/255, alpha: 1)

        // Next Button
        nextButton.setTitle("Әрі қарай", for: .normal)
        nextButton.setTitleColor(.white, for: .normal)
        nextButton.titleLabel?.font = .ozinshe(.semibold, size: 16)
        nextButton.layer.cornerRadius = 12
        nextButton.layer.masksToBounds = true

        nextButtonGradient.colors = [
            UIColor(red: 0x7E/255.0, green: 0x2D/255.0, blue: 0xFC/255.0, alpha: 1).cgColor,
            UIColor(red: 0xB3/255.0, green: 0x76/255.0, blue: 0xF7/255.0, alpha: 1).cgColor
        ]
        nextButtonGradient.startPoint = CGPoint(x: 0, y: 0.5)
        nextButtonGradient.endPoint = CGPoint(x: 1, y: 0.5)
        nextButtonGradient.cornerRadius = 12
        nextButton.layer.insertSublayer(nextButtonGradient, at: 0)

        view.addSubview(nextButton)

        nextButton.snp.makeConstraints {
            $0.left.right.equalToSuperview().inset(24)
            $0.bottom.equalToSuperview().inset(40)
            $0.height.equalTo(56)
        }

        nextButton.addTarget(self, action: #selector(nextTapped), for: .touchUpInside)

        // PageControl
        pageControl.numberOfPages = pages.count
        pageControl.currentPage = 0

        view.addSubview(pageControl)

        pageControl.snp.makeConstraints { make in
            make.bottom.equalTo(nextButton.snp.top).offset(-24)
            make.centerX.equalToSuperview()
        }

        // Skip Button
        skipButton.setTitle("Өткізу", for: .normal)
        skipButton.titleLabel?.font = UIFont(name: "SFProDisplay-Medium", size: 12) ?? .systemFont(ofSize: 12, weight: .medium)
        skipButton.setTitleColor(UIColor { t in
            t.userInterfaceStyle == .dark
                ? .white
                : UIColor(red: 17/255, green: 24/255, blue: 39/255, alpha: 1)
        }, for: .normal)
        skipButton.backgroundColor = UIColor { t in
            t.userInterfaceStyle == .dark
                ? UIColor(red: 17/255, green: 24/255, blue: 39/255, alpha: 1)
                : .white
        }
        skipButton.layer.cornerRadius = 8

        view.addSubview(skipButton)

        skipButton.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(10)
            make.right.equalToSuperview().inset(20)
            make.width.equalTo(70)
            make.height.equalTo(24)
        }

        skipButton.addTarget(self, action: #selector(skipTapped), for: .touchUpInside)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        nextButtonGradient.frame = nextButton.bounds
    }

    // MARK: - Actions

    @objc private func nextTapped() {
        guard let currentVC = viewControllers?.first as? OnboardingCell,
              let index = controllers.firstIndex(of: currentVC) else { return }

        if index < controllers.count - 1 {
            let next = controllers[index + 1]

            setViewControllers([next], direction: .forward, animated: true)
            pageControl.currentPage = index + 1
            updateUI(for: index + 1)
        } else {
            finish()
        }
    }

    @objc private func skipTapped() {
        finish()
    }
    
    private func updateUI(for index: Int) {
        let isLast = index == pages.count - 1

        nextButton.isHidden = !isLast

        // опционально:
        skipButton.isHidden = isLast
    }

    // MARK: - Finish

    private func finish() {
        guard !isFinishing else { return }
        isFinishing = true

        UserDefaults.standard.set(true, forKey: "hasSeenOnboarding")

        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = scene.windows.first else {
            isFinishing = false
            return
        }

        controllers.removeAll()

        let loginVC = LoginViewController()
        let nav = UINavigationController(rootViewController: loginVC)
        nav.navigationBar.isHidden = true

        UIView.transition(with: window,
                          duration: 0.3,
                          options: .transitionCrossDissolve,
                          animations: {
            window.rootViewController = nav
        })
    }
}

extension OnboardingViewController: UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    
    func pageViewController(_ pageViewController: UIPageViewController,
                           viewControllerBefore viewController: UIViewController) -> UIViewController? {

        guard let vc = viewController as? OnboardingCell,
              let index = controllers.firstIndex(of: vc),
              index > 0 else { return nil }

        return controllers[index - 1]
    }

    func pageViewController(_ pageViewController: UIPageViewController,
                           viewControllerAfter viewController: UIViewController) -> UIViewController? {

        guard let vc = viewController as? OnboardingCell,
              let index = controllers.firstIndex(of: vc),
              index < controllers.count - 1 else { return nil }

        return controllers[index + 1]
    }

    // Вызывается в начале свайпа — обновляем кнопки сразу, без задержки
    func pageViewController(_ pageViewController: UIPageViewController,
                           willTransitionTo pendingViewControllers: [UIViewController]) {
        guard let pendingVC = pendingViewControllers.first as? OnboardingCell,
              let index = controllers.firstIndex(of: pendingVC) else { return }
        updateUI(for: index)
    }

    // Вызывается после завершения анимации
    func pageViewController(_ pageViewController: UIPageViewController,
                           didFinishAnimating finished: Bool,
                           previousViewControllers: [UIViewController],
                           transitionCompleted completed: Bool) {

        guard let currentVC = viewControllers?.first as? OnboardingCell,
              let index = controllers.firstIndex(of: currentVC) else { return }

        pageControl.currentPage = index

        if !completed {
            // Пользователь отменил свайп — откатываем состояние кнопок
            updateUI(for: index)
        }
    }
}
