//
//  HabitPlan+Starters.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore

extension HabitPlan {
    static var starters: [HabitPlan] {
        [
            HabitPlan(name: String(localized: "Вода"), symbol: "drop.fill", tint: .sky, goal: 8),
            HabitPlan(name: String(localized: "Чтение"), symbol: "book.fill", tint: .amber),
            HabitPlan(name: String(localized: "Прогулка"), symbol: "figure.walk", tint: .mint),
            HabitPlan(name: String(localized: "Медитация"), symbol: "figure.mind.and.body", tint: .violet, goal: 2),
            HabitPlan(
                name: String(localized: "Тренировка"),
                symbol: "dumbbell.fill",
                tint: .coral,
                schedule: WeekdaySet([.monday, .wednesday, .friday])
            )
        ]
    }

    static var blank: HabitPlan {
        HabitPlan(name: "", symbol: "sparkles", tint: HabitTint.allCases.randomElement() ?? .sky)
    }
}
