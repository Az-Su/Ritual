//
//  Day.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import Foundation

/// Календарный день без времени и часового пояса: номер дня от 1970-01-01.
///
/// Отметка принадлежит дню, который видел пользователь, поэтому не съезжает при перелёте и переводе часов.
public struct Day: RawRepresentable, Hashable, Sendable {
    public let rawValue: Int

    public init(rawValue: Int) {
        self.rawValue = rawValue
    }

    public init(_ date: Date, timeZone: TimeZone = .current) {
        let local = date.timeIntervalSince1970 + Double(timeZone.secondsFromGMT(for: date))
        rawValue = Int((local / Self.secondsPerDay).rounded(.down))
    }

    public static var today: Day {
        Day(.now)
    }

    public var weekday: Weekday {
        // 1970-01-01 — четверг.
        let index = (rawValue + Weekday.thursday.rawValue) % 7
        return Weekday.allCases[index < 0 ? index + 7 : index]
    }

    public var dayOfMonth: Int {
        Self.calendar.component(.day, from: date)
    }

    public func startOfWeek(firstWeekday: Weekday) -> Day {
        advanced(by: -((weekday.rawValue - firstWeekday.rawValue + 7) % 7))
    }

    public func formatted(_ style: Date.FormatStyle) -> String {
        var style = style
        style.timeZone = .gmt
        return date.formatted(style)
    }

    private static let secondsPerDay = 86400.0

    private static let calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        return calendar
    }()

    /// Полдень дня по UTC: читать только в поясе `.gmt`.
    private var date: Date {
        Date(timeIntervalSince1970: (Double(rawValue) + 0.5) * Self.secondsPerDay)
    }
}

extension Day: Strideable {
    public static func < (lhs: Day, rhs: Day) -> Bool {
        lhs.rawValue < rhs.rawValue
    }

    public func distance(to other: Day) -> Int {
        other.rawValue - rawValue
    }

    public func advanced(by days: Int) -> Day {
        Day(rawValue: rawValue + days)
    }
}
