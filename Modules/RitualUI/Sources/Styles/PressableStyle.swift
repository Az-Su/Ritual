//
//  PressableStyle.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Поверхность проседает под пальцем и пружинит обратно.
public struct PressableStyle: ButtonStyle {
    let scale: Double

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? scale : 1)
            .animation(configuration.isPressed ? Motion.press : Motion.release, value: configuration.isPressed)
    }
}

public extension ButtonStyle where Self == PressableStyle {
    static var pressable: PressableStyle {
        PressableStyle(scale: 0.97)
    }

    static func pressable(scale: Double) -> PressableStyle {
        PressableStyle(scale: scale)
    }
}
