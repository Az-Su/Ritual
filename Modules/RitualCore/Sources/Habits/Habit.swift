//
//  Habit.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import Foundation

public struct Habit: Identifiable, Equatable, Sendable {
    public let id: UUID
    public var plan: HabitPlan
    public let createdOn: Day
    public var checkIns: [Day: CheckIn]

    public init(id: UUID = UUID(), plan: HabitPlan, createdOn: Day = .today, checkIns: [Day: CheckIn] = [:]) {
        self.id = id
        self.plan = plan
        self.createdOn = createdOn
        self.checkIns = checkIns
    }

    public func checkIn(on day: Day) -> CheckIn {
        checkIns[day] ?? CheckIn(count: 0, goal: plan.goal)
    }

    public func isDue(on day: Day) -> Bool {
        checkIns[day] != nil || (day >= createdOn && plan.schedule.contains(day.weekday))
    }

    /// Выполненные подряд дни, заканчивая `day`. Незапланированные дни серию не рвут,
    /// незакрытый `day` — тоже: он ещё не закончился.
    public func streak(asOf day: Day) -> Int {
        let start = firstDay
        var streak = checkIn(on: day).isComplete ? 1 : 0
        var cursor = day.advanced(by: -1)
        while cursor >= start {
            if checkIn(on: cursor).isComplete {
                streak += 1
            } else if isDue(on: cursor) {
                break
            }
            cursor = cursor.advanced(by: -1)
        }
        return streak
    }

    var firstDay: Day {
        checkIns.keys.min().map { min($0, createdOn) } ?? createdOn
    }
}
