//
//  CustomPageControl.swift
//  OzinsheDemo
//
//  Created by Yerkegali Abubakirov on 21.04.2026.
//

import UIKit
import SnapKit

final class CustomPageControl: UIView {

    private var indicators: [UIView] = []
    private let stack = UIStackView()

    var numberOfPages: Int = 0 {
        didSet { setup() }
    }

    var currentPage: Int = 0 {
        didSet { update() }
    }

    private func setup() {
        guard numberOfPages > 0 else { return }
        indicators.forEach { $0.removeFromSuperview() }
        indicators.removeAll()

        stack.axis = .horizontal
        stack.spacing = 4
        stack.alignment = .center

        addSubview(stack)

        stack.snp.remakeConstraints { make in
            make.edges.equalToSuperview()
        }

        for _ in 0..<numberOfPages {
            let dot = UIView()
            dot.backgroundColor = UIColor(red: 209/255, green: 213/255, blue: 219/255, alpha: 1)
            dot.clipsToBounds = true
            dot.layer.cornerRadius = 4

            stack.addArrangedSubview(dot)
            indicators.append(dot)

            dot.snp.makeConstraints { make in
                make.width.equalTo(8)
                make.height.equalTo(8)
            }
        }

        update()
    }

    private func update() {
        for (index, dot) in indicators.enumerated() {

            if index == currentPage {
                dot.backgroundColor = UIColor(red: 179/255, green: 118/255, blue: 247/255, alpha: 1)
                dot.layer.cornerRadius = 4
                dot.snp.updateConstraints {
                    $0.width.equalTo(24)
                    $0.height.equalTo(8)
                }
            } else {
                dot.backgroundColor = UIColor(red: 209/255, green: 213/255, blue: 219/255, alpha: 1)
                dot.layer.cornerRadius = 4
                dot.snp.updateConstraints {
                    $0.width.equalTo(8)
                    $0.height.equalTo(8)
                }
            }
        }

        UIView.animate(withDuration: 0.25) {
            self.layoutIfNeeded()
        }
    }
}
