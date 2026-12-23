//
//  CheckInRecord.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftData

@Model
final class CheckInRecord {
    var day: Int
    var count: Int
    var goal: Int
    var habit: HabitRecord?

    init(day: Day, checkIn: CheckIn, habit: HabitRecord) {
        self.day = day.rawValue
        count = checkIn.count
        goal = checkIn.goal
        self.habit = habit
    }
}
