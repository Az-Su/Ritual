//
//  HabitStore+Demo.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

#if DEBUG
import RitualCore
import SwiftData

extension HabitStore {
    /// Полгода правдоподобной истории в памяти: схема «Ritual Demo» и превью.
    static func demo(today: Day = .today) -> HabitStore {
        do {
            let store = try HabitStore(container: .ritual(inMemory: true))
            var random = SeededGenerator(state: 7)
            store.insert(HabitPlan.starters.enumerated().map { index, plan in
                demoHabit(plan, index: index, today: today, random: &random)
            })
            return store
        } catch {
            fatalError("Не удалось создать демо-хранилище: \(error)")
        }
    }

    private static func demoHabit(
        _ plan: HabitPlan,
        index: Int,
        today: Day,
        random: inout SeededGenerator
    ) -> Habit {
        let start = today.advanced(by: -180)
        var habit = Habit(plan: plan, createdOn: start)
        for day in start ..< today where habit.isDue(on: day) {
            let isRecent = day.distance(to: today) <= 3 + index * 4
            let isDone = isRecent || Double.random(in: 0 ..< 1, using: &random) < 0.78
            let count = isDone ? plan.goal : Int.random(in: 0 ..< plan.goal, using: &random)
            if count > 0 {
                habit.checkIns[day] = CheckIn(count: count, goal: plan.goal)
            }
        }
        if index == 0 {
            habit.checkIns[today] = CheckIn(count: 3, goal: plan.goal)
        } else if index == 1 {
            habit.checkIns[today] = CheckIn(count: plan.goal, goal: plan.goal)
        }
        return habit
    }
}

/// SplitMix64: одна и та же история при каждом запуске.
private struct SeededGenerator: RandomNumberGenerator {
    var state: UInt64

    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var value = state
        value = (value ^ (value >> 30)) &* 0xBF58_476D_1CE4_E5B9
        value = (value ^ (value >> 27)) &* 0x94D0_49BB_1331_11EB
        return value ^ (value >> 31)
    }
}
#endif
