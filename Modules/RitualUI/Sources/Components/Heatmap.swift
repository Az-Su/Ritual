//
//  Heatmap.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Сетка «недели × дни». Рисуется одним Canvas: год — это 365 ячеек.
@Animatable
public struct Heatmap: View {
    public struct Column: Equatable {
        /// Подпись над колонкой, если с неё начинается месяц.
        public var title: String?
        /// Сверху вниз; `nil` — день не запланирован.
        public var levels: [Double?]

        public init(title: String?, levels: [Double?]) {
            self.title = title
            self.levels = levels
        }
    }

    /// 0…1: ячейки проявляются волной от последней недели.
    private var reveal: Double
    @AnimatableIgnored private var columns: [Column]
    @AnimatableIgnored private var color: Color

    @AnimatableIgnored private static let cell = 14.0
    @AnimatableIgnored private static let gap = 4.0
    @AnimatableIgnored private static let header = 20.0

    public init(columns: [Column], color: Color, reveal: Double) {
        self.columns = columns
        self.color = color
        self.reveal = reveal
    }

    public var body: some View {
        Canvas { context, _ in
            let step = Self.cell + Self.gap
            for (index, column) in columns.enumerated() {
                let x = Double(index) * step
                if let title = column.title {
                    let text = Text(title).font(.caption).foregroundStyle(.secondary)
                    context.draw(text, at: CGPoint(x: x, y: 0), anchor: .topLeading)
                }
                for (row, level) in column.levels.enumerated() {
                    let presence = presence(column: index, row: row)
                    guard presence > 0 else { continue }
                    let size = (level == nil ? 4 : Self.cell) * (0.5 + 0.5 * presence)
                    let rect = CGRect(
                        x: x + (Self.cell - size) / 2,
                        y: Self.header + Double(row) * step + (Self.cell - size) / 2,
                        width: size,
                        height: size
                    )
                    let path = Path(roundedRect: rect, cornerRadius: size * 0.3)
                    context.opacity = presence
                    context.fill(path, with: .color(Palette.well))
                    if let level, level > 0 {
                        context.opacity = presence * (0.25 + 0.75 * level)
                        context.fill(path, with: .color(color))
                    }
                    context.opacity = 1
                }
            }
        }
        .frame(
            width: Double(columns.count) * (Self.cell + Self.gap) - Self.gap,
            height: Self.header + 7 * (Self.cell + Self.gap) - Self.gap
        )
    }

    private func presence(column: Int, row: Int) -> Double {
        let delay = Double(min(columns.count - 1 - column, 24)) / 24 * 0.6 + Double(row) / 7 * 0.15
        return min(max((reveal - delay) / 0.25, 0), 1)
    }
}
