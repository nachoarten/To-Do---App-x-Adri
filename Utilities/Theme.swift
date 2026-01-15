import SwiftUI

enum AppTheme {
    static let background = Color(hex: 0xFAF8F3, darkHex: 0x1A1A1A)
    static let surface = Color(hex: 0xFFFFFF, darkHex: 0x222222)
    static let textPrimary = Color(hex: 0x2C2C2C, darkHex: 0xF5F3ED)
    static let textSecondary = Color(hex: 0x6E6E6E, darkHex: 0xB8B3AA)
    static let accent = Color(hex: 0x6B8EFF, darkHex: 0x8DA8FF)
    static let completed = Color(hex: 0x9A9A9A, darkHex: 0x7F7B74)
    static let separatorStart = Color(hex: 0x6B8EFF, darkHex: 0x8DA8FF)
    static let separatorEnd = Color(hex: 0x6B8EFF, darkHex: 0x8DA8FF).opacity(0.1)
}

extension Color {
    init(hex: UInt32, darkHex: UInt32) {
        self = Color(UIColor { trait in
            let value = trait.userInterfaceStyle == .dark ? darkHex : hex
            let red = CGFloat((value & 0xFF0000) >> 16) / 255
            let green = CGFloat((value & 0x00FF00) >> 8) / 255
            let blue = CGFloat(value & 0x0000FF) / 255
            return UIColor(red: red, green: green, blue: blue, alpha: 1)
        })
    }
}
