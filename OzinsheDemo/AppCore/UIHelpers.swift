//
//  UIHelpers.swift
//  OzinsheDemo
//
//  Created by Yerkegali Abubakirov on 21.04.2026.
//

import UIKit

enum OzinsheFontWeight {
    case regular
    case medium
    case semibold
    case bold
}

extension UIFont {
    static func ozinshe(_ weight: OzinsheFontWeight, size: CGFloat) -> UIFont {
        let fontName: String

        switch weight {
        case .regular:
            fontName = "SFProDisplay-Regular"
        case .medium:
            fontName = "SFProDisplay-Medium"
        case .semibold:
            fontName = "SFProDisplay-Semibold"
        case .bold:
            fontName = "SFProDisplay-Bold"
        }

        return UIFont(name: fontName, size: size) ?? .systemFont(ofSize: size, weight: .regular)
    }
}


enum AppColor {
    
    // MARK: - Gray
    case gray50
    case gray100
    case gray200
    case gray300
    case gray400
    case gray500
    case gray600
    case gray700
    case gray800
    case gray900
    
    // MARK: - Primary
    case primary50
    case primary100
    case primary200
    case primary300
    case primary400
    case primary500
    case primary600
    case primary700
    case primary800
    case primary900
    
    // MARK: - Additional
    case green500
    case yellow500
    case blue500
    
    var uiColor: UIColor {
        switch self {
        case .gray50:   return UIColor(named: "Gray50")   ?? .systemGray6
        case .gray100:  return UIColor(named: "Gray100")  ?? .systemGray5
        case .gray200:  return UIColor(named: "Gray200")  ?? .systemGray4
        case .gray300:  return UIColor(named: "Gray300")  ?? .systemGray3
        case .gray400:  return UIColor(named: "Gray400")  ?? .systemGray2
        case .gray500:  return UIColor(named: "Gray500")  ?? .systemGray
        case .gray600:  return UIColor(named: "Gray600")  ?? .systemGray
        case .gray700:  return UIColor(named: "Gray700")  ?? .darkGray
        case .gray800:  return UIColor(named: "Gray800")  ?? .darkGray
        case .gray900:  return UIColor(named: "Gray900")  ?? .black

        case .primary50:  return UIColor(named: "Primary50")  ?? .systemPurple
        case .primary100: return UIColor(named: "Primary100") ?? .systemPurple
        case .primary200: return UIColor(named: "Primary200") ?? .systemPurple
        case .primary300: return UIColor(named: "Primary300") ?? .systemPurple
        case .primary400: return UIColor(named: "Primary400") ?? .systemPurple
        case .primary500: return UIColor(named: "Primary500") ?? UIColor(red: 179/255, green: 118/255, blue: 247/255, alpha: 1)
        case .primary600: return UIColor(named: "Primary600") ?? .systemPurple
        case .primary700: return UIColor(named: "Primary700") ?? .systemPurple
        case .primary800: return UIColor(named: "Primary800") ?? .systemPurple
        case .primary900: return UIColor(named: "Primary900") ?? .systemPurple

        case .green500:  return UIColor(named: "Green500")  ?? .systemGreen
        case .yellow500: return UIColor(named: "Yellow500") ?? .systemYellow
        case .blue500:   return UIColor(named: "Blue500")   ?? .systemBlue
        }
    }
}

// MARK: - AppTheme

// Все семантические цвета приложения с поддержкой Dark Mode.
// UIColor(dynamicProvider:) автоматически переключает цвет при смене темы —
// не нужно вручную вызывать setNeedsDisplay или перезапускать экран.
// Исключение: layer.borderColor (CGColor) — требует ручного обновления
// в traitCollectionDidChange (_:) каждого ViewController.
struct AppTheme {
    struct Colors {
        // Фон экрана
        static let background = UIColor { t in
            t.userInterfaceStyle == .dark
                ? UIColor(red: 17/255,  green: 24/255,  blue: 39/255,  alpha: 1)
                : .white
        }

        // Фон TextField
        static let textFieldBackground = UIColor { t in
            t.userInterfaceStyle == .dark
                ? UIColor(red: 28/255, green: 36/255, blue: 49/255, alpha: 1)
                : .white
        }

        // Рамка TextField (нормальное состояние)
        static let textFieldBorder = UIColor { t in
            t.userInterfaceStyle == .dark
                ? UIColor(red: 55/255, green: 65/255, blue: 81/255, alpha: 1)
                : UIColor(red: 229/255, green: 231/255, blue: 235/255, alpha: 1)
        }

        // Основной текст (заголовки, label'ы полей)
        static let primaryText = UIColor { t in
            t.userInterfaceStyle == .dark
                ? .white
                : UIColor(red: 17/255, green: 24/255, blue: 39/255, alpha: 1)
        }

        // Вторичный текст (subtitle, подписи)
        static let secondaryText = UIColor { t in
            t.userInterfaceStyle == .dark
                ? UIColor(red: 156/255, green: 163/255, blue: 175/255, alpha: 1)
                : UIColor(red: 107/255, green: 114/255, blue: 128/255, alpha: 1)
        }

        // Фон социальных кнопок (Apple, Google)
        static let socialButtonBackground = UIColor { t in
            t.userInterfaceStyle == .dark
                ? UIColor(red: 75/255, green: 85/255, blue: 99/255, alpha: 1)
                : .white
        }

        // Рамка социальных кнопок
        static let socialButtonBorder = UIColor { t in
            t.userInterfaceStyle == .dark
                ? UIColor(red: 75/255, green: 85/255, blue: 99/255, alpha: 1)
                : UIColor(red: 229/255, green: 231/255, blue: 235/255, alpha: 1)
        }
    }
}
