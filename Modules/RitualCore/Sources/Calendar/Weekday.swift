//
//  Weekday.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import Foundation

public enum Weekday: Int, CaseIterable, Sendable {
    case monday, tuesday, wednesday, thursday, friday, saturday, sunday

    /// - Parameter calendarIndex: номер из `Calendar`, где 1 — воскресенье.
    public init(calendarIndex: Int) {
        self = Self.allCases[(calendarIndex + 5) % 7]
    }

    /// Индекс в массивах `Calendar.weekdaySymbols`, где 0 — воскресенье.
    public var symbolIndex: Int {
        (rawValue + 1) % 7
    }

    public static func week(startingOn first: Weekday) -> [Weekday] {
        Array(allCases[first.rawValue...] + allCases[..<first.rawValue])
    }
}
