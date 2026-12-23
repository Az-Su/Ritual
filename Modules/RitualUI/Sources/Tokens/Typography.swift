//
//  Typography.swift
//  RitualUI
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftUI

/// Характер задаёт расширенное начертание в заголовках и числах; текст остаётся системным.
public extension Font {
    static let display = Font.largeTitle.bold().width(.expanded)
    static let metric = Font.title2.weight(.semibold).width(.expanded).monospacedDigit()
    static let cardTitle = Font.body.weight(.semibold)
    static let detail = Font.subheadline.monospacedDigit()
    static let label = Font.footnote.weight(.medium).monospacedDigit()
}
