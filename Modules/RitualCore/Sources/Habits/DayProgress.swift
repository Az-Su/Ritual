//
//  DayProgress.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

/// Итог дня по всем привычкам.
public struct DayProgress: Equatable, Sendable {
    public let due: Int
    public let completed: Int
    /// Учитывает частичные отметки, поэтому растёт на каждое касание.
    public let fraction: Double
    /// Цвета выполненных привычек — из них складывается цвет дня.
    public let tints: [HabitTint]

    public init(day: Day, habits: [Habit]) {
        var due = 0
        var total = 0.0
        var tints: [HabitTint] = []
        for habit in habits where habit.isDue(on: day) {
            let checkIn = habit.checkIn(on: day)
            due += 1
            total += checkIn.fraction
            if checkIn.isComplete {
                tints.append(habit.plan.tint)
            }
        }
        self.due = due
        completed = tints.count
        fraction = due == 0 ? 0 : total / Double(due)
        self.tints = tints
    }

    public var isComplete: Bool {
        due > 0 && completed == due
    }
}
