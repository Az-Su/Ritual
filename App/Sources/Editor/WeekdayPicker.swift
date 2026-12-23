//
//  WeekdayPicker.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct WeekdayPicker: View {
    @Binding var selection: WeekdaySet
    let color: Color

    @Environment(\.calendar) private var calendar

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Weekday.week(startingOn: Weekday(calendarIndex: calendar.firstWeekday)), id: \.self) { weekday in
                let isSelected = selection.contains(weekday)
                Button {
                    withAnimation(Motion.select) { selection.toggle(weekday) }
                } label: {
                    Text(calendar.veryShortStandaloneWeekdaySymbols[weekday.symbolIndex])
                        .font(.label)
                        .foregroundStyle(isSelected ? AnyShapeStyle(Palette.ink) : AnyShapeStyle(.secondary))
                        .frame(width: 40, height: 40)
                        .background(isSelected ? color : Palette.well, in: .circle)
                        .frame(maxWidth: .infinity, minHeight: Metrics.minimumTapArea)
                        .contentShape(.rect)
                }
                .buttonStyle(.pressable(scale: 0.84))
                .accessibilityLabel(calendar.standaloneWeekdaySymbols[weekday.symbolIndex])
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .dynamicTypeSize(...DynamicTypeSize.xxLarge)
        .sensoryFeedback(.selection, trigger: selection)
    }
}
