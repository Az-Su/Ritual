//
//  StatsRow.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct StatsRow: View {
    let stats: HabitStats

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: Space.l))
            : AnyLayout(HStackLayout(alignment: .top, spacing: Space.m))

        layout {
            StatItem(title: "Лучшая серия", value: stats.bestStreak.formatted())
            StatItem(
                title: "За 30 дней",
                value: stats.recentRate.map { $0.formatted(.percent.precision(.fractionLength(0))) } ?? "—"
            )
            StatItem(title: "Всего дней", value: stats.completedDays.formatted())
        }
        .padding(Space.l)
        .background(Palette.surface, in: .rect(cornerRadius: Metrics.cardRadius))
        .animation(Motion.select, value: stats)
    }
}
