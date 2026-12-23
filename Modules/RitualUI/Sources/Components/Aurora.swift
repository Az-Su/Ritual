//
//  Aurora.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Живой фон из набранных цветов; без цветов его нет.
public struct Aurora: View {
    private let colors: [Color]
    private let strength: Double

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.scenePhase) private var scenePhase

    public init(colors: [Color], strength: Double) {
        self.colors = colors
        self.strength = strength
    }

    public var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 30, paused: isStill)) { timeline in
            MeshGradient(
                width: 3,
                height: 3,
                points: Self.points(at: reduceMotion ? 0 : timeline.date.timeIntervalSinceReferenceDate),
                colors: ColorBlend.mesh(colors, filler: Palette.canvas)
            )
        }
        .opacity(colors.isEmpty ? 0 : strength * (colorScheme == .dark ? 0.6 : 0.85))
        .mask {
            LinearGradient(
                stops: [.init(color: .black, location: 0), .init(color: .clear, location: 1)],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        .animation(reduceMotion ? Motion.reduced : Motion.ambient, value: colors)
        .animation(reduceMotion ? Motion.reduced : Motion.ambient, value: strength)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private var isStill: Bool {
        reduceMotion || colors.isEmpty || scenePhase != .active
    }

    private static func points(at time: TimeInterval) -> [SIMD2<Float>] {
        func drift(_ speed: Double, _ phase: Double, _ reach: Double) -> Float {
            Float(0.5 + sin(time * speed + phase) * reach)
        }
        return [
            [0, 0], [drift(0.31, 0, 0.16), 0], [1, 0],
            [0, drift(0.27, 1, 0.14)], [drift(0.43, 2, 0.2), drift(0.37, 3, 0.18)], [1, drift(0.33, 4, 0.14)],
            [0, 1], [drift(0.29, 5, 0.16), 1], [1, 1]
        ]
    }
}

#Preview {
    Aurora(colors: [.orange, .mint, .indigo], strength: 1)
        .ignoresSafeArea()
}
