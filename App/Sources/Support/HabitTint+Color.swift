//
//  HabitTint+Color.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import SwiftUI

extension HabitTint {
    /// Светлота подобрана ровной: на каждом читается `Palette.ink`.
    var color: Color {
        switch self {
        case .coral: Color(.displayP3, red: 0.98, green: 0.48, blue: 0.40)
        case .amber: Color(.displayP3, red: 0.99, green: 0.73, blue: 0.29)
        case .lime: Color(.displayP3, red: 0.74, green: 0.87, blue: 0.36)
        case .mint: Color(.displayP3, red: 0.42, green: 0.86, blue: 0.67)
        case .sky: Color(.displayP3, red: 0.42, green: 0.76, blue: 0.98)
        case .indigo: Color(.displayP3, red: 0.55, green: 0.61, blue: 0.99)
        case .violet: Color(.displayP3, red: 0.74, green: 0.57, blue: 0.98)
        case .rose: Color(.displayP3, red: 0.98, green: 0.56, blue: 0.74)
        }
    }

    var name: LocalizedStringResource {
        switch self {
        case .coral: "Коралловый"
        case .amber: "Янтарный"
        case .lime: "Лаймовый"
        case .mint: "Мятный"
        case .sky: "Небесный"
        case .indigo: "Индиго"
        case .violet: "Фиолетовый"
        case .rose: "Розовый"
        }
    }
}
