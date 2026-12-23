//
//  IconDisc.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Иконка привычки на её цвете. На залитой карточке диск сливается с фоном: цвет вылился из него.
public struct IconDisc: View {
    private let symbol: String
    private let color: Color
    private let size: Double

    public init(symbol: String, color: Color, size: Double = 48) {
        self.symbol = symbol
        self.color = color
        self.size = size
    }

    public var body: some View {
        Image(systemName: symbol)
            .font(.system(size: size * 0.42, weight: .semibold))
            .foregroundStyle(Palette.ink)
            .contentTransition(.symbolEffect(.replace))
            .frame(width: size, height: size)
            .background(color, in: .circle)
            .accessibilityHidden(true)
    }
}
