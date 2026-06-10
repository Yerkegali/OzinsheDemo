////
////  SplashViewController.swift
////  OzinsheDemo
////
////  Created by Codex on 21.04.2026.
////
//
//import UIKit
//import SnapKit
//
//final class SplashViewController: UIViewController {
//
//    private let backgroundView = UIView()
//    private let topShapeView = UIView()
//    private let leftShapeView = UIView()
//    private let bottomShapeView = UIView()
//    private let logoImageView = UIImageView()
//    private let fallbackLogoLabel = UILabel()
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupUI()
//    }
//
//    private func setupUI() {
//        view.backgroundColor = .white
//
//        backgroundView.backgroundColor = UIColor(hex: "D9C0F6")
//        view.addSubview(backgroundView)
//        backgroundView.snp.makeConstraints { make in
//            make.edges.equalToSuperview()
//        }
//
//        topShapeView.backgroundColor = UIColor(hex: "B98DE8")
//        topShapeView.layer.cornerRadius = 56
//        topShapeView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
//
//        leftShapeView.backgroundColor = UIColor(hex: "5C16D2")
//        leftShapeView.layer.cornerRadius = 52
//
//        bottomShapeView.backgroundColor = UIColor(hex: "4B16B7")
//        bottomShapeView.layer.cornerRadius = 44
//
//        [topShapeView, leftShapeView, bottomShapeView].forEach(view.addSubview)
//
//        topShapeView.snp.makeConstraints { make in
//            make.top.equalToSuperview().offset(-16)
//            make.leading.equalToSuperview().offset(-90)
//            make.trailing.equalToSuperview().offset(64)
//            make.height.equalToSuperview().multipliedBy(0.42)
//        }
//
//        leftShapeView.snp.makeConstraints { make in
//            make.leading.equalToSuperview().offset(-34)
//            make.trailing.equalToSuperview().offset(32)
//            make.centerY.equalToSuperview().offset(-28)
//            make.height.equalToSuperview().multipliedBy(0.36)
//        }
//        leftShapeView.transform = CGAffineTransform(rotationAngle: -.pi / 7)
//
//        bottomShapeView.snp.makeConstraints { make in
//            make.leading.equalToSuperview().offset(-44)
//            make.trailing.equalToSuperview().offset(20)
//            make.bottom.equalToSuperview().offset(110)
//            make.height.equalToSuperview().multipliedBy(0.55)
//        }
//        bottomShapeView.transform = CGAffineTransform(rotationAngle: -.pi / 16)
//
//        if let logoImage = UIImage(named: "logo")?.withRenderingMode(.alwaysTemplate) {
//            logoImageView.image = logoImage
//            logoImageView.tintColor = .white
//        }
//        logoImageView.contentMode = .scaleAspectFit
//
//        fallbackLogoLabel.text = "Özinşe"
//        fallbackLogoLabel.textColor = .white
//        fallbackLogoLabel.font = .ozinshe(.bold, size: 30)
//        fallbackLogoLabel.textAlignment = .center
//        fallbackLogoLabel.isHidden = logoImageView.image != nil
//
//        [logoImageView, fallbackLogoLabel].forEach(view.addSubview)
//
//        logoImageView.snp.makeConstraints { make in
//            make.centerX.equalToSuperview()
//            make.centerY.equalToSuperview().offset(96)
//            make.width.equalTo(180)
//            make.height.equalTo(56)
//        }
//
//        fallbackLogoLabel.snp.makeConstraints { make in
//            make.center.equalTo(logoImageView)
//        }
//    }
//}
