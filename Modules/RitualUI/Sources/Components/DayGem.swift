//
//  DayGem.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// День в миниатюре: кольцо прогресса, а закрытый день — диск из набранных цветов.
public struct DayGem: View {
    private let title: String
    private let fraction: Double
    private let colors: [Color]
    private let isComplete: Bool

    public init(title: String, fraction: Double, colors: [Color], isComplete: Bool) {
        self.title = title
        self.fraction = fraction
        self.colors = colors
        self.isComplete = isComplete
    }

    public var body: some View {
        ZStack {
            Circle()
                .inset(by: 1.5)
                .stroke(Palette.well, lineWidth: 3)
                .opacity(isComplete ? 0 : 1)
            Circle()
                .inset(by: 1.5)
                .trim(from: 0, to: fraction)
                .stroke(gradient, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .opacity(fraction > 0 && !isComplete ? 1 : 0)
            MeshGradient(
                width: 2,
                height: 2,
                points: [[0, 0], [1, 0], [0, 1], [1, 1]],
                colors: ColorBlend.corners(colors)
            )
            .clipShape(.circle)
            .scaleEffect(isComplete ? 1 : 0.4)
            .opacity(isComplete ? 1 : 0)
            Text(title)
                .font(.label)
                .foregroundStyle(isComplete ? AnyShapeStyle(Palette.ink) : AnyShapeStyle(.primary))
        }
        .frame(width: 36, height: 36)
        .dynamicTypeSize(...DynamicTypeSize.xxLarge)
        .animation(Motion.pour, value: fraction)
        .animation(Motion.pour, value: isComplete)
    }

    private var gradient: LinearGradient {
        LinearGradient(
            colors: colors.isEmpty ? [.secondary] : colors,
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

#Preview {
    HStack {
        DayGem(title: "21", fraction: 0, colors: [], isComplete: false)
        DayGem(title: "22", fraction: 0.6, colors: [.mint, .indigo], isComplete: false)
        DayGem(title: "23", fraction: 1, colors: [.orange, .pink, .indigo], isComplete: true)
    }
    .padding()
}
