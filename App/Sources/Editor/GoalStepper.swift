//
//  GoalStepper.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct GoalStepper: View {
    @Binding var goal: Int

    var body: some View {
        HStack(spacing: Space.m) {
            Text("Раз в день")
            Spacer()
            StepButton(title: "Меньше", symbol: "minus") { change(by: -1) }
                .disabled(goal <= HabitPlan.goalRange.lowerBound)
            Text(goal, format: .number)
                .font(.metric)
                .contentTransition(.numericText(value: Double(goal)))
                .frame(minWidth: 40)
            StepButton(title: "Больше", symbol: "plus") { change(by: 1) }
                .disabled(goal >= HabitPlan.goalRange.upperBound)
        }
        .sensoryFeedback(.selection, trigger: goal)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Раз в день")
        .accessibilityValue(goal.formatted())
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: change(by: 1)
            case .decrement: change(by: -1)
            @unknown default: break
            }
        }
    }

    private func change(by step: Int) {
        guard HabitPlan.goalRange.contains(goal + step) else { return }
        withAnimation(Motion.select) { goal += step }
    }
}
