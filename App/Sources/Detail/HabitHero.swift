//
//  HabitHero.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct HabitHero: View {
    let plan: HabitPlan
    let streak: Int

    @Environment(\.calendar) private var calendar

    var body: some View {
        VStack(alignment: .leading, spacing: Space.l) {
            IconDisc(symbol: plan.symbol, color: plan.tint.color, size: 72)
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(plan.name)
                    .font(.display)
                    .accessibilityAddTraits(.isHeader)
                Text("\(plan.goal) раз в день · \(plan.schedule.title(in: calendar))")
                    .font(.detail)
                    .foregroundStyle(.secondary)
            }
            VStack(alignment: .leading, spacing: 0) {
                Text("Текущая серия")
                    .font(.label)
                    .foregroundStyle(.secondary)
                Text("\(streak) дней")
                    .font(.system(size: 56, weight: .bold).width(.expanded))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                    .contentTransition(.numericText(value: Double(streak)))
                    .animation(Motion.pour, value: streak)
            }
            .accessibilityElement(children: .combine)
        }
    }
}
