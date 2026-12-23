//
//  PourShape.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Заливка слева направо с живой кромкой.
@Animatable
nonisolated struct PourShape: Shape {
    var progress: Double
    /// Каждый всплеск увеличивает значение на 1: между целыми кромка волнуется, на целых успокаивается.
    var surge: Double
    @AnimatableIgnored var sway: Double

    func path(in rect: CGRect) -> Path {
        guard progress > 0.001 else { return Path() }

        let level = min(progress, 1)
        let swing = abs(sin(surge * .pi))
        let meniscus = 2.5 * sin(level * .pi)
        let amplitude = meniscus + swing * min(rect.height * 0.12, 10)
        // Небольшой запас: пружина долго подходит к 1, и без него справа тянулась бы светлая щель.
        let edge = rect.width * progress * 1.05
        let segments = 28

        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        for segment in 0 ... segments {
            let position = Double(segment) / Double(segments)
            // Две волны разной длины: одна синусоида на такой высоте выглядит стрелкой.
            let long = sin((position * 0.8 + surge + sway) * 2 * .pi)
            let short = sin((position * 1.9 - surge + sway) * 2 * .pi)
            let wave = (long * 0.6 + short * 0.4) * amplitude
            path.addLine(to: CGPoint(
                x: rect.minX + max(edge + wave, 0),
                y: rect.minY + position * rect.height
            ))
        }
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}
