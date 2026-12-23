//
//  HabitStatsTests.swift
//  RitualCoreTests
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import Testing

struct HabitStatsTests {
    /// Среда.
    private let today = Day(rawValue: 20810)

    @Test
    func `Незакрытый сегодняшний день не рвёт серию`() {
        let habit = habit(completed: [1, 2, 3])
        #expect(habit.streak(asOf: today) == 3)
        #expect(HabitStats(habit: habit, today: today).currentStreak == 3)
    }

    @Test
    func `Пропущенный запланированный день рвёт серию`() {
        let habit = habit(completed: [0, 1, 3, 4, 5])
        let stats = HabitStats(habit: habit, today: today)
        #expect(habit.streak(asOf: today) == 2)
        #expect(stats.currentStreak == 2)
        #expect(stats.bestStreak == 3)
        #expect(stats.completedDays == 5)
    }

    @Test
    func `Незапланированные дни серию не рвут`() {
        #expect(today.weekday == .wednesday)
        // Среда, понедельник, пятница, среда.
        let habit = habit(completed: [0, 2, 5, 7], schedule: WeekdaySet([.monday, .wednesday, .friday]))
        #expect(habit.streak(asOf: today) == 4)
        #expect(HabitStats(habit: habit, today: today).currentStreak == 4)
    }

    @Test
    func `Частичная отметка не считается выполнением`() {
        var habit = habit(completed: [2])
        habit.checkIns[today.advanced(by: -1)] = CheckIn(count: 3, goal: 8)
        #expect(habit.streak(asOf: today) == 0)
    }

    @Test
    func `Процент считается по запланированным дням без незакрытого сегодня`() {
        let habit = habit(completed: [1, 2, 3], createdDaysAgo: 4)
        #expect(HabitStats(habit: habit, today: today).recentRate == 0.75)
    }

    @Test
    func `У новой привычки процента нет`() {
        let stats = HabitStats(habit: habit(completed: [], createdDaysAgo: 0), today: today)
        #expect(stats.recentRate == nil)
        #expect(stats.currentStreak == 0)
    }

    @Test
    func `День собирает цвета только выполненных привычек`() {
        var water = habit(completed: [])
        water.plan.tint = .sky
        water.checkIns[today] = CheckIn(count: 4, goal: 8)
        var reading = habit(completed: [0])
        reading.plan.tint = .amber
        let gym = habit(completed: [], schedule: .weekend)

        let progress = DayProgress(day: today, habits: [water, reading, gym])
        #expect(progress.due == 2)
        #expect(progress.tints == [.amber])
        #expect(progress.fraction == 0.75)
        #expect(progress.isComplete == false)
    }

    private func habit(
        completed daysAgo: [Int],
        schedule: WeekdaySet = .everyDay,
        createdDaysAgo: Int = 10
    ) -> Habit {
        Habit(
            plan: HabitPlan(name: "Тест", symbol: "star", tint: .mint, schedule: schedule),
            createdOn: today.advanced(by: -createdDaysAgo),
            checkIns: Dictionary(uniqueKeysWithValues: daysAgo.map {
                (today.advanced(by: -$0), CheckIn(count: 1, goal: 1))
            })
        )
    }
}
