//
//  EditorNameCard.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

/// Живой вид будущей карточки: имя вводится прямо на залитом цветом фоне.
struct EditorNameCard: View {
    @Binding var plan: HabitPlan
    @FocusState.Binding var isFocused: Bool

    var body: some View {
        HStack(spacing: Space.m) {
            IconDisc(symbol: plan.symbol, color: plan.tint.color)
            TextField("Название", text: $plan.name, prompt: Text("Название").foregroundStyle(Palette.ink.opacity(0.45)))
                .font(.title3.bold())
                .submitLabel(.done)
                .focused($isFocused)
        }
        .foregroundStyle(Palette.ink)
        .tint(Palette.ink)
        .padding(Space.l)
        .frame(minHeight: 80)
        .background(plan.tint.color, in: .rect(cornerRadius: Metrics.cardRadius))
        .animation(Motion.select, value: plan.tint)
        .animation(Motion.select, value: plan.symbol)
    }
}
