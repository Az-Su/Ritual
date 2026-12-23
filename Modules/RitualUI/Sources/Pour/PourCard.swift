//
//  PourCard.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Карточка, которую заливает цвет по мере прогресса.
///
/// Контент рисуется дважды: обычным цветом и чернилами под маской заливки,
/// поэтому текст меняет цвет ровно по кромке.
public struct PourCard<Content: View>: View {
    private let progress: Double
    private let color: Color
    private let content: Content

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var surge = 0.0

    public init(progress: Double, color: Color, @ContentBuilder content: () -> Content) {
        self.progress = progress
        self.color = color
        self.content = content()
    }

    public var body: some View {
        content
            .background(Palette.surface)
            .overlay {
                ZStack {
                    PourShape(progress: progress, surge: surge, sway: 0.35)
                        .fill(color.opacity(0.4))
                    content
                        .foregroundStyle(Palette.ink, Palette.ink.opacity(0.7))
                        .background(fill)
                        .mask { PourShape(progress: progress, surge: surge, sway: 0) }
                }
                .animation(reduceMotion ? Motion.reduced : Motion.pour, value: progress)
                .animation(Motion.select, value: color)
                .allowsHitTesting(false)
                .accessibilityHidden(true)
            }
            .clipShape(.rect(cornerRadius: Metrics.cardRadius))
            .contentShape(.rect(cornerRadius: Metrics.cardRadius))
            .onChange(of: progress) {
                guard !reduceMotion else { return }
                withAnimation(Motion.pour) { surge += 1 }
            }
    }

    private var fill: some ShapeStyle {
        LinearGradient(colors: [color, color.mix(with: .white, by: 0.22)], startPoint: .leading, endPoint: .trailing)
    }
}

#Preview {
    @Previewable @State var progress = 0.4

    PourCard(progress: progress, color: .orange) {
        Label("Коснитесь карточки", systemImage: "drop.fill")
            .frame(maxWidth: .infinity, minHeight: 80)
    }
    .onTapGesture { progress = progress >= 1 ? 0 : progress + 0.3 }
    .padding()
    .background(Palette.canvas)
}
