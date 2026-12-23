//
//  HistoryCard.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct HistoryCard: View {
    let habit: Habit
    let today: Day

    @Environment(\.calendar) private var calendar
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var reveal = 0.0

    var body: some View {
        VStack(alignment: .leading, spacing: Space.m) {
            Text("История")
                .font(.cardTitle)
                .padding(.horizontal, Space.l)
                .accessibilityAddTraits(.isHeader)
            ScrollView(.horizontal) {
                Heatmap(columns: columns, color: habit.plan.tint.color, reveal: reveal)
            }
            .contentMargins(.horizontal, Space.l, for: .scrollContent)
            .defaultScrollAnchor(.trailing)
            .scrollIndicators(.hidden)
        }
        .padding(.vertical, Space.l)
        .background(Palette.surface, in: .rect(cornerRadius: Metrics.cardRadius))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("История за год")
        .accessibilityValue("Выполнено дней: \(habit.checkIns.values.count(where: \.isComplete))")
        .onAppear {
            withAnimation(reduceMotion ? Motion.reduced : .smooth(duration: 1.2).delay(0.15)) { reveal = 1 }
        }
    }

    private var columns: [Heatmap.Column] {
        let firstWeekday = Weekday(calendarIndex: calendar.firstWeekday)
        let currentWeek = today.startOfWeek(firstWeekday: firstWeekday)
        return stride(from: currentWeek.advanced(by: -51 * 7), through: currentWeek, by: 7).map { week in
            let days = week ... min(week.advanced(by: 6), today)
            return Heatmap.Column(
                title: days.first { $0.dayOfMonth == 1 }?.formatted(.dateTime.month(.abbreviated)),
                levels: days.map { habit.isDue(on: $0) ? habit.checkIn(on: $0).fraction : nil }
            )
        }
    }
}
