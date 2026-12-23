//
//  HabitRecord.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import Foundation
import SwiftData

@Model
final class HabitRecord {
    var id: UUID
    var name: String
    var symbol: String
    var tint: String
    var goal: Int
    var schedule: Int
    var createdOn: Int
    var position: Int
    @Relationship(deleteRule: .cascade, inverse: \CheckInRecord.habit) var checkIns: [CheckInRecord] = []

    init(_ habit: Habit, position: Int) {
        id = habit.id
        name = habit.plan.name
        symbol = habit.plan.symbol
        tint = habit.plan.tint.rawValue
        goal = habit.plan.goal
        schedule = habit.plan.schedule.rawValue
        createdOn = habit.createdOn.rawValue
        self.position = position
    }

    var plan: HabitPlan {
        get {
            HabitPlan(
                name: name,
                symbol: symbol,
                tint: HabitTint(rawValue: tint) ?? .sky,
                goal: goal,
                schedule: WeekdaySet(rawValue: schedule)
            )
        }
        set {
            name = newValue.name
            symbol = newValue.symbol
            tint = newValue.tint.rawValue
            goal = newValue.goal
            schedule = newValue.schedule.rawValue
        }
    }
}
