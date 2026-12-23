//
//  RippleModifier.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

private struct RippleModifier: ViewModifier {
    let trigger: Int
    let origin: @Sendable (CGSize) -> CGPoint

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private nonisolated static let duration = 0.9
    private nonisolated static let amplitude = 10.0

    func body(content: Content) -> some View {
        let isAllowed = !reduceMotion
        content.keyframeAnimator(initialValue: 0.0, trigger: trigger) { [origin] view, elapsed in
            view.visualEffect { effect, proxy in
                effect.layerEffect(
                    ShaderLibrary.bundle(#bundle).ripple(
                        .float2(origin(proxy.size)),
                        .float(elapsed),
                        .float(Self.amplitude)
                    ),
                    maxSampleOffset: CGSize(width: Self.amplitude, height: Self.amplitude),
                    isEnabled: isAllowed && elapsed > 0 && elapsed < Self.duration
                )
            }
        } keyframes: { _ in
            MoveKeyframe(0)
            LinearKeyframe(Self.duration, duration: Self.duration)
        }
    }
}

public extension View {
    /// Пускает волну по поверхности при каждом изменении `trigger`.
    func ripple(trigger: Int, origin: @escaping @Sendable (CGSize) -> CGPoint) -> some View {
        modifier(RippleModifier(trigger: trigger, origin: origin))
    }
}
