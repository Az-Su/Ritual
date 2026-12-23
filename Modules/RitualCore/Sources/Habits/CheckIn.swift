//
//  CheckIn.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

/// Отметки за один день.
public struct CheckIn: Equatable, Sendable {
    public var count: Int
    /// Цель на момент отметки: новая цель привычки не переписывает историю.
    public var goal: Int

    public init(count: Int, goal: Int) {
        self.count = count
        self.goal = goal
    }

    public var isComplete: Bool {
        count >= goal
    }

    public var fraction: Double {
        min(Double(count) / Double(goal), 1)
    }
}
