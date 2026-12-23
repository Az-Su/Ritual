//
//  TodayHeader.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct TodayHeader: View {
    let day: Day
    let today: Day
    let progress: DayProgress

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(title)
                    .font(.display)
                    .accessibilityAddTraits(.isHeader)
                Text(status)
                    .font(.detail)
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: Space.m)
            if progress.due > 0 {
                Text("\(progress.completed)/\(progress.due)")
                    .font(.metric)
                    .accessibilityHidden(true)
            }
        }
        .contentTransition(.numericText(value: Double(progress.completed)))
        .animation(Motion.select, value: progress)
        .animation(Motion.select, value: day)
    }

    private var title: String {
        switch day.distance(to: today) {
        case 0: String(localized: "Сегодня")
        case 1: String(localized: "Вчера")
        default: day.formatted(.dateTime.weekday(.wide)).localizedCapitalized
        }
    }

    private var status: String {
        let date = day.formatted(.dateTime.day().month(.wide))
        if progress.due == 0 {
            return String(localized: "\(date) · свободный день")
        }
        if progress.isComplete {
            return String(localized: "\(date) · день собран")
        }
        return String(localized: "\(date) · осталось \(progress.due - progress.completed)")
    }
}
