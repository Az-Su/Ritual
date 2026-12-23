//
//  StepButton.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualUI
import SwiftUI

struct StepButton: View {
    let title: LocalizedStringKey
    let symbol: String
    let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    var body: some View {
        Button(title, systemImage: symbol, action: action)
            .labelStyle(.iconOnly)
            .font(.cardTitle)
            .frame(width: Metrics.minimumTapArea, height: Metrics.minimumTapArea)
            .background(Palette.well, in: .circle)
            .contentShape(.circle)
            .opacity(isEnabled ? 1 : 0.35)
            .buttonRepeatBehavior(.enabled)
            .buttonStyle(.pressable(scale: 0.84))
    }
}
