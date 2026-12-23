//
//  CheckInBar.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct CheckInBar: View {
    let habit: Habit
    let day: Day

    @Environment(HabitStore.self) private var store
    @State private var feedback = CheckInFeedback()

    var body: some View {
        let checkIn = habit.checkIn(on: day)

        Button(action: advance) {
            Label {
                Text(title(for: checkIn))
                    .contentTransition(.numericText(value: Double(checkIn.count)))
            } icon: {
                Image(systemName: checkIn.isComplete ? "checkmark" : "plus")
                    .contentTransition(.symbolEffect(.replace))
            }
            .font(.cardTitle)
            .foregroundStyle(Palette.ink)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.glassProminent)
        .buttonBorderShape(.capsule)
        .controlSize(.extraLarge)
        .tint(habit.plan.tint.color)
        .animation(Motion.select, value: checkIn)
        .sensoryFeedback(trigger: feedback) { _, new in new.sensory }
        .padding(.horizontal, Space.l)
        .padding(.bottom, Space.s)
        .frame(maxWidth: Metrics.readableWidth)
    }

    private func title(for checkIn: CheckIn) -> LocalizedStringResource {
        if checkIn.isComplete {
            "Готово на сегодня"
        } else if checkIn.goal > 1 {
            "Отметить · \(checkIn.count) из \(checkIn.goal)"
        } else {
            "Отметить"
        }
    }

    private func advance() {
        guard let checkIn = store.advance(habit.id, on: day) else { return }
        feedback.register(checkIn)
    }
}
