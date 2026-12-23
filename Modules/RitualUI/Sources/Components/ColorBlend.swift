//
//  ColorBlend.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Раскладка набранных цветов по узлам `MeshGradient`.
nonisolated enum ColorBlend {
    /// Сетка 3×3. Меньше трёх цветов дополняются `filler`: иначе вместо переливов выходит ровная заливка.
    static func mesh(_ colors: [Color], filler: Color) -> [Color] {
        let palette = colors + Array(repeating: filler, count: max(3 - colors.count, 0))
        // Каждый ряд сдвинут на два цвета: при любом их числе колонки не совпадают и полос нет.
        return (0 ..< 9).map { palette[($0 % 3 + $0 / 3 * 2) % palette.count] }
    }

    /// Сетка 2×2 для мелких элементов, где девять узлов превращаются в пестроту.
    static func corners(_ colors: [Color]) -> [Color] {
        guard !colors.isEmpty else { return Array(repeating: .clear, count: 4) }
        return (0 ..< 4).map { colors[$0 * max(colors.count, 4) / 4 % colors.count] }
    }
}
