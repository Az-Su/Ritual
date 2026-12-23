//
//  WeekPage.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct WeekPage: View {
    let start: Day
    let today: Day
    let habits: [Habit]
    @Binding var selection: Day

    @Environment(\.calendar) private var calendar
    @Namespace private var highlight

    var body: some View {
        HStack(spacing: 0) {
            ForEach(start ..< start.advanced(by: 7), id: \.self) { day in
                let progress = DayProgress(day: day, habits: habits)
                Button {
                    withAnimation(Motion.select) { selection = day }
                } label: {
                    VStack(spacing: Space.s) {
                        Text(calendar.veryShortStandaloneWeekdaySymbols[day.weekday.symbolIndex])
                            .font(.label)
                            .foregroundStyle(day == today ? .primary : .secondary)
                        DayGem(
                            title: day.dayOfMonth.formatted(),
                            fraction: progress.fraction,
                            colors: progress.tints.map(\.color),
                            isComplete: progress.isComplete
                        )
                    }
                    .padding(.vertical, Space.s)
                    .frame(maxWidth: .infinity)
                    .background {
                        if day == selection {
                            RoundedRectangle(cornerRadius: Metrics.cardRadius)
                                .fill(Palette.surface)
                                .padding(.horizontal, 2)
                                .matchedGeometryEffect(id: "selection", in: highlight)
                        }
                    }
                    .contentShape(.rect)
                }
                .buttonStyle(.pressable(scale: 0.92))
                .disabled(day > today)
                .opacity(day > today ? 0.35 : 1)
                .accessibilityLabel(day.formatted(.dateTime.weekday(.wide).day().month(.wide)))
                .accessibilityValue("Выполнено \(progress.completed) из \(progress.due)")
                .accessibilityAddTraits(day == selection ? .isSelected : [])
            }
        }
        .padding(.horizontal, Space.m)
    }
}
