//
//  HabitStore.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import Foundation
import Observation
import SwiftData

/// Единственная точка чтения и записи привычек.
///
/// Экран читает значения из памяти, SwiftData остаётся деталью хранения: кадр не ждёт базу,
/// а карточки сравниваются как значения и перерисовываются только при своих изменениях.
@MainActor
@Observable
public final class HabitStore {
    public private(set) var habits: [Habit] = []
    public var failure: StoreFailure?

    @ObservationIgnored private let context: ModelContext
    @ObservationIgnored private var records: [Habit.ID: StoredHabit] = [:]

    public init(container: ModelContainer) throws {
        context = ModelContext(container)
        context.autosaveEnabled = false
        try load()
    }

    public subscript(id: Habit.ID) -> Habit? {
        habits.first { $0.id == id }
    }

    public func create(_ plan: HabitPlan) {
        insert([Habit(plan: plan)])
    }

    public func insert(_ newHabits: [Habit]) {
        var position = (records.values.map(\.record.position).max() ?? -1) + 1
        for habit in newHabits {
            let record = HabitRecord(habit, position: position)
            context.insert(record)
            var stored = StoredHabit(record: record)
            for (day, checkIn) in habit.checkIns {
                stored.checkIns[day] = insertCheckIn(checkIn, on: day, into: record)
            }
            records[habit.id] = stored
            position += 1
        }
        habits += newHabits
        save()
    }

    /// Новая цель действует с `today`; прошлые дни сохраняют свою.
    public func update(_ id: Habit.ID, plan: HabitPlan, today: Day = .today) {
        guard let index = index(of: id), let stored = records[id] else { return }
        habits[index].plan = plan
        stored.record.plan = plan
        if let checkIn = habits[index].checkIns[today] {
            write(CheckIn(count: min(checkIn.count, plan.goal), goal: plan.goal), at: index, on: today)
        }
        save()
    }

    public func delete(_ id: Habit.ID) {
        guard let index = index(of: id), let stored = records.removeValue(forKey: id) else { return }
        habits.remove(at: index)
        context.delete(stored.record)
        save()
    }

    /// Добавляет отметку, а у выполненной привычки снимает последнюю.
    @discardableResult
    public func advance(_ id: Habit.ID, on day: Day) -> CheckIn? {
        guard let index = index(of: id) else { return nil }
        var checkIn = habits[index].checkIn(on: day)
        checkIn.count += checkIn.isComplete ? -1 : 1
        write(checkIn, at: index, on: day)
        save()
        return checkIn
    }

    public func reset(_ id: Habit.ID, on day: Day) {
        guard let index = index(of: id) else { return }
        write(CheckIn(count: 0, goal: habits[index].plan.goal), at: index, on: day)
        save()
    }

    private func index(of id: Habit.ID) -> Int? {
        habits.firstIndex { $0.id == id }
    }

    private func write(_ checkIn: CheckIn, at index: Int, on day: Day) {
        let id = habits[index].id
        guard let stored = records[id] else { return }
        if checkIn.count == 0 {
            habits[index].checkIns[day] = nil
            if let record = records[id]?.checkIns.removeValue(forKey: day) {
                context.delete(record)
            }
        } else {
            habits[index].checkIns[day] = checkIn
            if let record = stored.checkIns[day] {
                record.count = checkIn.count
                record.goal = checkIn.goal
            } else {
                records[id]?.checkIns[day] = insertCheckIn(checkIn, on: day, into: stored.record)
            }
        }
    }

    private func insertCheckIn(_ checkIn: CheckIn, on day: Day, into habit: HabitRecord) -> CheckInRecord {
        let record = CheckInRecord(day: day, checkIn: checkIn, habit: habit)
        context.insert(record)
        return record
    }

    private func save() {
        do {
            try context.save()
        } catch {
            failure = StoreFailure(reason: error.localizedDescription)
            context.rollback()
            // Экран должен показывать то, что действительно лежит в базе.
            do {
                try load()
            } catch {
                failure = StoreFailure(reason: error.localizedDescription)
            }
        }
    }

    private func load() throws {
        var descriptor = FetchDescriptor<HabitRecord>(sortBy: [SortDescriptor(\.position)])
        descriptor.relationshipKeyPathsForPrefetching = [\.checkIns]
        let fetched = try context.fetch(descriptor)

        records = [:]
        habits = fetched.map { record in
            var stored = StoredHabit(record: record)
            var checkIns: [Day: CheckIn] = [:]
            for checkIn in record.checkIns {
                let day = Day(rawValue: checkIn.day)
                stored.checkIns[day] = checkIn
                checkIns[day] = CheckIn(count: checkIn.count, goal: checkIn.goal)
            }
            records[record.id] = stored
            return Habit(
                id: record.id,
                plan: record.plan,
                createdOn: Day(rawValue: record.createdOn),
                checkIns: checkIns
            )
        }
    }
}

private struct StoredHabit {
    let record: HabitRecord
    var checkIns: [Day: CheckInRecord] = [:]
}
