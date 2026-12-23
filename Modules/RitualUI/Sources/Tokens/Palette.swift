//
//  Palette.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

public nonisolated enum Palette {
    public static let canvas = Color(uiColor: .systemGroupedBackground)
    public static let surface = Color(uiColor: .secondarySystemGroupedBackground)
    /// Углубления: дорожки колец, невыбранные кнопки.
    public static let well = Color(uiColor: .tertiarySystemFill)
    /// Текст и иконки поверх цвета привычки. Не зависит от темы: цвета привычек одинаково светлые в обеих.
    public static let ink = Color(.displayP3, red: 0.08, green: 0.07, blue: 0.11)
}
