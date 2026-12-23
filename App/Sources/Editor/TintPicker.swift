//
//  TintPicker.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct TintPicker: View {
    @Binding var selection: HabitTint
    @Namespace private var ring

    var body: some View {
        HStack(spacing: 0) {
            ForEach(HabitTint.allCases, id: \.self) { tint in
                Button {
                    withAnimation(Motion.select) { selection = tint }
                } label: {
                    Circle()
                        .fill(tint.color)
                        .padding(6)
                        .background {
                            if tint == selection {
                                Circle()
                                    .strokeBorder(tint.color, lineWidth: 3)
                                    .matchedGeometryEffect(id: "ring", in: ring)
                            }
                        }
                        .frame(maxWidth: Metrics.minimumTapArea)
                        .aspectRatio(1, contentMode: .fit)
                        .frame(maxWidth: .infinity, minHeight: Metrics.minimumTapArea)
                        .contentShape(.rect)
                }
                .buttonStyle(.pressable(scale: 0.84))
                .accessibilityLabel(Text(tint.name))
                .accessibilityAddTraits(tint == selection ? .isSelected : [])
            }
        }
        .sensoryFeedback(.selection, trigger: selection)
    }
}
