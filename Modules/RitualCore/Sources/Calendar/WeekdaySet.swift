//
//  WeekdaySet.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

/// Дни недели, на которые запланирована привычка.
public struct WeekdaySet: OptionSet, Hashable, Sendable {
    public let rawValue: Int

    public init(rawValue: Int) {
        self.rawValue = rawValue
    }

    public init(_ weekday: Weekday) {
        rawValue = 1 << weekday.rawValue
    }

    public init(_ weekdays: [Weekday]) {
        self = weekdays.reduce(into: []) { $0.formUnion(WeekdaySet($1)) }
    }

    public static let workdays = WeekdaySet([.monday, .tuesday, .wednesday, .thursday, .friday])
    public static let weekend = WeekdaySet([.saturday, .sunday])
    public static let everyDay: WeekdaySet = [.workdays, .weekend]

    public func contains(_ weekday: Weekday) -> Bool {
        contains(WeekdaySet(weekday))
    }

    public mutating func toggle(_ weekday: Weekday) {
        formSymmetricDifference(WeekdaySet(weekday))
    }
}
