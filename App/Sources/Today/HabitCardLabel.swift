//
//  HabitCardLabel.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct HabitCardLabel: View {
    let plan: HabitPlan
    let checkIn: CheckIn
    let streak: Int

    var body: some View {
        HStack(spacing: Space.m) {
            IconDisc(symbol: plan.symbol, color: plan.tint.color)
            VStack(alignment: .leading, spacing: 2) {
                Text(plan.name)
                    .font(.cardTitle)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                HStack(spacing: Space.s) {
                    if checkIn.goal > 1 {
                        Text("\(checkIn.count) из \(checkIn.goal)")
                    }
                    if streak > 0 {
                        Label(streak.formatted(), systemImage: "flame.fill")
                            .labelIconToTitleSpacing(Space.xs)
                            .accessibilityLabel("Серия: \(streak) дней")
                    }
                    if checkIn.goal == 1, streak == 0 {
                        Text("Начните серию")
                    }
                }
                .font(.detail)
                .foregroundStyle(.secondary)
                .contentTransition(.numericText(value: Double(checkIn.count)))
            }
            Spacer(minLength: 0)
        }
        .padding(Space.l)
        .padding(.trailing, Metrics.dial + Space.m)
        .frame(maxWidth: .infinity, minHeight: 80)
        .animation(Motion.select, value: checkIn)
    }
}
