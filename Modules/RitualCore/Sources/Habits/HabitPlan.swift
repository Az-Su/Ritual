//
//  HabitPlan.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import Foundation

/// Всё, что пользователь настраивает в привычке.
public struct HabitPlan: Equatable, Sendable {
    public static let goalRange = 1 ... 20

    public var name: String
    public var symbol: String
    public var tint: HabitTint
    /// Сколько отметок нужно за день.
    public var goal: Int
    public var schedule: WeekdaySet

    public init(name: String, symbol: String, tint: HabitTint, goal: Int = 1, schedule: WeekdaySet = .everyDay) {
        self.name = name
        self.symbol = symbol
        self.tint = tint
        self.goal = goal
        self.schedule = schedule
    }

    public var isValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !schedule.isEmpty
    }
}
