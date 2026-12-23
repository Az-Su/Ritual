//
//  SymbolPicker.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualUI
import SwiftUI

struct SymbolPicker: View {
    @Binding var selection: String
    let color: Color

    private static let symbols = [
        "sparkles", "drop.fill", "book.fill", "figure.walk", "figure.run", "figure.mind.and.body",
        "dumbbell.fill", "bicycle", "figure.pool.swim", "bed.double.fill", "moon.stars.fill", "sun.max.fill",
        "leaf.fill", "fork.knife", "cup.and.saucer.fill", "pills.fill", "heart.fill", "brain.fill",
        "pencil.and.scribble", "paintbrush.pointed.fill", "guitars.fill", "headphones", "camera.fill", "terminal.fill",
        "graduationcap.fill", "globe", "phone.down.fill", "banknote.fill", "house.fill", "pawprint.fill"
    ]

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 48), spacing: Space.s)], spacing: Space.s) {
            ForEach(Self.symbols, id: \.self) { symbol in
                let isSelected = symbol == selection
                Button {
                    withAnimation(Motion.select) { selection = symbol }
                } label: {
                    Image(systemName: symbol)
                        .font(.title3)
                        .foregroundStyle(isSelected ? AnyShapeStyle(Palette.ink) : AnyShapeStyle(.primary))
                        .frame(width: 48, height: 48)
                        .background(isSelected ? color : Palette.well, in: .circle)
                }
                .buttonStyle(.pressable(scale: 0.84))
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .sensoryFeedback(.selection, trigger: selection)
    }
}
