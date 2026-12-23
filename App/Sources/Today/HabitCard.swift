//
//  HabitCard.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct HabitCard: View {
    let habit: Habit
    let day: Day
    @Binding var editor: EditorRequest?

    @Environment(HabitStore.self) private var store
    @State private var ripples = 0
    @State private var feedback = CheckInFeedback()
    @State private var isConfirmingDelete = false

    var body: some View {
        let checkIn = habit.checkIn(on: day)
        let color = habit.plan.tint.color

        NavigationLink(value: Route.habit(habit.id)) {
            PourCard(progress: checkIn.fraction, color: color) {
                HabitCardLabel(plan: habit.plan, checkIn: checkIn, streak: habit.streak(asOf: day))
            }
        }
        .buttonStyle(.pressable)
        .overlay(alignment: .trailing) {
            Button(action: advance) {
                ProgressDial(count: checkIn.count, goal: checkIn.goal, color: color)
            }
            .buttonStyle(.pressable(scale: 0.84))
            .padding(.trailing, Space.l)
            .accessibilityLabel(checkIn.isComplete ? "Снять отметку" : "Отметить")
            .accessibilityValue("\(habit.plan.name), \(checkIn.count) из \(checkIn.goal)")
        }
        .ripple(trigger: ripples) { size in
            CGPoint(x: size.width - Space.l - Metrics.dial / 2, y: size.height / 2)
        }
        .sensoryFeedback(trigger: feedback) { _, new in new.sensory }
        .contentShape(.contextMenuPreview, .rect(cornerRadius: Metrics.cardRadius))
        .contextMenu {
            Button("Изменить", systemImage: "slider.horizontal.3") { editor = .edit(habit) }
            if checkIn.count > 0 {
                Button("Сбросить день", systemImage: "arrow.counterclockwise") { store.reset(habit.id, on: day) }
            }
            Button("Удалить", systemImage: "trash", role: .destructive) { isConfirmingDelete = true }
        }
        .deleteConfirmation(for: habit, isPresented: $isConfirmingDelete) {
            withAnimation(Motion.select) { store.delete(habit.id) }
        }
    }

    private func advance() {
        guard let checkIn = store.advance(habit.id, on: day) else { return }
        feedback.register(checkIn)
        if checkIn.isComplete {
            ripples += 1
        }
    }
}
