//
//  Motion.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Единый характер движения. Новая анимация сначала ищет себя здесь.
public nonisolated enum Motion {
    /// Палец коснулся: ответ в пределах пары кадров.
    public static let press = Animation.snappy(duration: 0.14)
    /// Палец отпущен.
    public static let release = Animation.spring(duration: 0.42, bounce: 0.42)
    /// Выбор, переключение, перестановка.
    public static let select = Animation.snappy(duration: 0.32, extraBounce: 0.06)
    /// Цвет заливает поверхность.
    public static let pour = Animation.spring(duration: 0.72, bounce: 0.12)
    /// Медленные фоновые перемены.
    public static let ambient = Animation.smooth(duration: 1.1)
    /// Замена любому из них при «Уменьшении движения».
    public static let reduced = Animation.easeOut(duration: 0.2)
}
