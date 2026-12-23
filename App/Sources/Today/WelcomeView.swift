//
//  WelcomeView.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

/// Первый запуск: одно касание — и привычка есть.
struct WelcomeView: View {
    @Environment(HabitStore.self) private var store

    private let starters = HabitPlan.starters

    var body: some View {
        VStack(alignment: .leading, spacing: Space.xxl) {
            VStack(alignment: .leading, spacing: Space.s) {
                Text("Соберите\nсвой день")
                    .font(.display)
                    .accessibilityAddTraits(.isHeader)
                Text("Каждая выполненная привычка добавляет дню свой цвет. Начните с одной.")
                    .foregroundStyle(.secondary)
            }
            VStack(spacing: Space.m) {
                ForEach(starters, id: \.symbol) { plan in
                    Button {
                        withAnimation(Motion.pour) { store.create(plan) }
                    } label: {
                        HStack(spacing: Space.m) {
                            IconDisc(symbol: plan.symbol, color: plan.tint.color)
                            Text(plan.name)
                                .font(.cardTitle)
                            Spacer()
                            Image(systemName: "plus")
                                .font(.cardTitle)
                                .foregroundStyle(.secondary)
                                .accessibilityHidden(true)
                        }
                        .padding(Space.l)
                        .background(Palette.surface, in: .rect(cornerRadius: Metrics.cardRadius))
                    }
                    .buttonStyle(.pressable)
                }
            }
        }
        .padding(Space.l)
        .frame(maxWidth: Metrics.readableWidth)
        .frame(maxWidth: .infinity)
    }
}
