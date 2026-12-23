//
//  WeekdaySet+Title.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import Foundation
import RitualCore

extension WeekdaySet {
    func title(in calendar: Calendar) -> String {
        switch self {
        case .everyDay: String(localized: "каждый день")
        case .workdays: String(localized: "по будням")
        case .weekend: String(localized: "по выходным")
        default:
            Weekday.week(startingOn: Weekday(calendarIndex: calendar.firstWeekday))
                .filter(contains)
                .map { calendar.shortWeekdaySymbols[$0.symbolIndex] }
                .formatted(.list(type: .and, width: .narrow))
        }
    }
}
