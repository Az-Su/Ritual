//
//  CheckInFeedback.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import SwiftUI

/// Тактильный ответ на отметку. Привязан к касанию, а не к числу: смена дня в ленте молчит.
struct CheckInFeedback: Equatable {
    private var taps = 0
    private var last: CheckIn?

    mutating func register(_ checkIn: CheckIn) {
        let wasComplete = last?.isComplete ?? false
        isUndo = wasComplete && !checkIn.isComplete
        last = checkIn
        taps += 1
    }

    private var isUndo = false

    var sensory: SensoryFeedback? {
        guard let last else { return nil }
        if last.isComplete {
            return .success
        }
        return isUndo ? .impact(weight: .light, intensity: 0.5) : .impact(flexibility: .soft, intensity: 0.8)
    }
}
