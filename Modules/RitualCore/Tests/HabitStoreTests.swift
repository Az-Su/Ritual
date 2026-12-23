//
//  HabitStoreTests.swift
//  RitualCoreTests
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import SwiftData
import Testing

@MainActor
struct HabitStoreTests {
    private let container: ModelContainer
    private let store: HabitStore
    private let today = Day.today

    init() throws {
        container = try .ritual(inMemory: true)
        store = try HabitStore(container: container)
    }

    @Test
    func `Отметки доходят до цели, следующее касание снимает последнюю`() throws {
        let id = try create(goal: 2)
        #expect(store.advance(id, on: today) == CheckIn(count: 1, goal: 2))
        #expect(store.advance(id, on: today) == CheckIn(count: 2, goal: 2))
        #expect(store.advance(id, on: today) == CheckIn(count: 1, goal: 2))
    }

    @Test
    func `Данные переживают перезапуск`() throws {
        let first = try create(name: "Вода", goal: 3)
        let second = try create(name: "Чтение")
        store.advance(first, on: today)
        store.advance(second, on: today)
        store.advance(second, on: today)

        let reopened = try HabitStore(container: container)
        #expect(reopened.habits == store.habits)
        #expect(reopened.habits.map(\.plan.name) == ["Вода", "Чтение"])
        #expect(reopened[second]?.checkIns.isEmpty == true)
    }

    @Test
    func `Новая цель меняет сегодня и не трогает историю`() throws {
        let yesterday = today.advanced(by: -1)
        let id = try create(goal: 1)
        store.advance(id, on: yesterday)
        store.advance(id, on: today)

        var plan = try #require(store[id]).plan
        plan.goal = 4
        store.update(id, plan: plan)

        let reopened = try #require(try HabitStore(container: container)[id])
        #expect(reopened.checkIn(on: yesterday).isComplete)
        #expect(reopened.checkIn(on: today) == CheckIn(count: 1, goal: 4))
    }

    @Test
    func `Удаление убирает привычку вместе с отметками`() throws {
        let id = try create()
        store.advance(id, on: today)
        store.delete(id)

        #expect(store.habits.isEmpty)
        #expect(try HabitStore(container: container).habits.isEmpty)
        #expect(store.failure == nil)
    }

    @Test
    func `Сброс дня очищает только этот день`() throws {
        let id = try create(goal: 5)
        store.advance(id, on: today.advanced(by: -1))
        store.advance(id, on: today)
        store.advance(id, on: today)
        store.reset(id, on: today)

        #expect(store[id]?.checkIns.keys.map(\.self) == [today.advanced(by: -1)])
    }

    private func create(name: String = "Тест", goal: Int = 1) throws -> Habit.ID {
        store.create(HabitPlan(name: name, symbol: "star", tint: .sky, goal: goal))
        return try #require(store.habits.last).id
    }
}
