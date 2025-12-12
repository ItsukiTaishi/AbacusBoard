//
//  Color.swift
//  Abacus
//
//  Created by 山田大陽 on 2025/12/12.
//

import SwiftUI

// INFO: 例：Color(hex: "#000000")
extension Color {
    init(hex: String, opacity: Double = 1.0) {
        var hex = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hex = hex.replacingOccurrences(of: "#", with: "")

        guard hex.count == 6,
              let value = Int(hex, radix: 16) else {
            self = .clear
            return
        }

        let r = Double((value >> 16) & 0xFF) / 255.0
        let g = Double((value >> 8) & 0xFF) / 255.0
        let b = Double(value & 0xFF) / 255.0

        self = Color(.sRGB, red: r, green: g, blue: b, opacity: opacity)
    }
}
