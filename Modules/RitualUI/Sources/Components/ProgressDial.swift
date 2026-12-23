//
//  ProgressDial.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Круг отметки: пустой, со счётом или закрытый галочкой.
public struct ProgressDial: View {
    private let count: Int
    private let goal: Int
    private let color: Color

    public init(count: Int, goal: Int, color: Color) {
        self.count = count
        self.goal = goal
        self.color = color
    }

    public var body: some View {
        ZStack {
            Circle()
                .fill(Palette.surface)
            Circle()
                .inset(by: 4)
                .stroke(Palette.well, lineWidth: 4)
                .opacity(isComplete ? 0 : 1)
            Circle()
                .inset(by: 4)
                .trim(from: 0, to: fraction)
                .stroke(color, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .opacity(isComplete || count == 0 ? 0 : 1)
            Circle()
                .fill(Palette.ink)
                .scaleEffect(isComplete ? 1 : 0.2)
                .opacity(isComplete ? 1 : 0)
            if isComplete {
                Image(systemName: "checkmark")
                    .font(.title3.bold())
                    .foregroundStyle(color)
                    .transition(.scale(scale: 0.3).combined(with: .opacity))
            } else if goal > 1 {
                Text(count, format: .number)
                    .font(.label)
                    .contentTransition(.numericText(value: Double(count)))
                    .transition(.opacity)
            }
        }
        .frame(width: Metrics.dial, height: Metrics.dial)
        .dynamicTypeSize(...DynamicTypeSize.xxLarge)
        .animation(Motion.select, value: count)
        .contentShape(.circle)
    }

    private var isComplete: Bool {
        count >= goal
    }

    private var fraction: Double {
        min(Double(count) / Double(goal), 1)
    }
}

#Preview {
    HStack {
        ProgressDial(count: 0, goal: 1, color: .orange)
        ProgressDial(count: 3, goal: 8, color: .orange)
        ProgressDial(count: 1, goal: 1, color: .orange)
    }
    .padding()
    .background(Palette.canvas)
}
