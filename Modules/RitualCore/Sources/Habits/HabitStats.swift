//
//  HabitStats.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

public struct HabitStats: Equatable, Sendable {
    public let currentStreak: Int
    public let bestStreak: Int
    public let completedDays: Int
    /// Доля выполненных среди запланированных за последние 30 дней; `nil`, пока считать не из чего.
    public let recentRate: Double?

    public init(habit: Habit, today: Day) {
        let recentStart = today.advanced(by: -29)
        var run = 0
        var best = 0
        var completed = 0
        var recentCompleted = 0
        var recentDue = 0

        let start = min(habit.firstDay, today)
        for day in start ... today {
            let isComplete = habit.checkIn(on: day).isComplete
            if isComplete {
                run += 1
                completed += 1
                best = max(best, run)
            } else if day != today, habit.isDue(on: day) {
                run = 0
            }

            // Сегодняшний незакрытый день не портит процент.
            guard day >= recentStart, isComplete || (day != today && habit.isDue(on: day)) else { continue }
            recentDue += 1
            recentCompleted += isComplete ? 1 : 0
        }

        currentStreak = run
        bestStreak = best
        completedDays = completed
        recentRate = recentDue == 0 ? nil : Double(recentCompleted) / Double(recentDue)
    }
}
