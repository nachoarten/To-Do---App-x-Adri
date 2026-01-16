import SwiftUI

enum AppTheme {
    static let background = Color(hex: 0xF8F6F1, darkHex: 0x171717)
    static let surface = Color(hex: 0xFFFFFF, darkHex: 0x232323)
    static let textPrimary = Color(hex: 0x1F1F1F, darkHex: 0xF3F0E8)
    static let textSecondary = Color(hex: 0x6A6A6A, darkHex: 0xB2ADA2)
    static let accent = Color(hex: 0x6C7DFF, darkHex: 0x92A2FF)
    static let completed = Color(hex: 0x9B9B9B, darkHex: 0x7C776F)
    static let separatorStart = Color(hex: 0x6C7DFF, darkHex: 0x92A2FF)
    static let separatorEnd = Color(hex: 0x6C7DFF, darkHex: 0x92A2FF).opacity(0.12)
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
