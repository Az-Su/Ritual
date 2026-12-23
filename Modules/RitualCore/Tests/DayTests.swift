//
//  DayTests.swift
//  RitualCoreTests
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import Foundation
import RitualCore
import Testing

struct DayTests {
    @Test(arguments: [
        ("2026-12-23T18:59:59Z", "2026-12-23"),
        ("2026-12-23T19:00:00Z", "2026-12-24")
    ])
    func `День определяется по часовому поясу пользователя`(instant: String, expected: String) throws {
        let timeZone = try #require(TimeZone(secondsFromGMT: 5 * 3600))
        let day = try Day(Date(instant, strategy: .iso8601), timeZone: timeZone)
        #expect(day.formatted(.iso8601Day) == expected)
    }

    @Test
    func `Перевод часов не теряет и не дублирует дни`() throws {
        let timeZone = try #require(TimeZone(identifier: "Europe/Berlin"))
        let before = try Day(Date("2026-10-24T22:30:00Z", strategy: .iso8601), timeZone: timeZone)
        let after = try Day(Date("2026-10-25T22:30:00Z", strategy: .iso8601), timeZone: timeZone)
        #expect(before.distance(to: after) == 0)
        #expect(before.weekday == .sunday)
    }

    @Test(arguments: [(Weekday.monday, 21), (.sunday, 20), (.wednesday, 23)])
    func `Начало недели зависит от первого дня в календаре`(first: Weekday, expected: Int) throws {
        let wednesday = try Day(Date("2026-12-23T12:00:00Z", strategy: .iso8601), timeZone: .gmt)
        #expect(wednesday.weekday == .wednesday)
        #expect(wednesday.startOfWeek(firstWeekday: first).dayOfMonth == expected)
    }

    @Test
    func `Дни до 1970 года получают верный день недели`() {
        #expect(Day(rawValue: -1).weekday == .wednesday)
        #expect(Day(rawValue: -4).weekday == .sunday)
    }
}

private extension Date.FormatStyle {
    static var iso8601Day: Date.FormatStyle {
        Date.FormatStyle(locale: Locale(identifier: "en_CA")).year().month(.twoDigits).day(.twoDigits)
    }
}
