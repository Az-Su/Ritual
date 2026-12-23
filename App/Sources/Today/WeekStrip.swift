//
//  WeekStrip.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

/// Недели листаются страницами; лента начинается с первой недели истории.
struct WeekStrip: View {
    @Binding var selection: Day
    let today: Day

    @Environment(HabitStore.self) private var store
    @Environment(\.calendar) private var calendar
    @State private var position = ScrollPosition(idType: Day.self)

    var body: some View {
        let firstWeekday = Weekday(calendarIndex: calendar.firstWeekday)

        ScrollView(.horizontal) {
            LazyHStack(spacing: 0) {
                ForEach(weeks(firstWeekday: firstWeekday), id: \.self) { week in
                    WeekPage(start: week, today: today, habits: store.habits, selection: $selection)
                        .containerRelativeFrame(.horizontal)
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .scrollPosition($position)
        .defaultScrollAnchor(.trailing)
        .scrollIndicators(.hidden)
        .onChange(of: selection) {
            withAnimation(Motion.select) {
                position.scrollTo(id: selection.startOfWeek(firstWeekday: firstWeekday))
            }
        }
    }

    private func weeks(firstWeekday: Weekday) -> [Day] {
        let earliest = store.habits.map(\.createdOn).min() ?? today
        // Хотя бы месяц: пустую ленту из одной недели не полистать.
        let first = min(earliest, today.advanced(by: -21)).startOfWeek(firstWeekday: firstWeekday)
        return Array(stride(from: first, through: today.startOfWeek(firstWeekday: firstWeekday), by: 7))
    }
}
