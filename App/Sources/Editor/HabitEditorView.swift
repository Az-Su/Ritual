//
//  HabitEditorView.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct HabitEditorView: View {
    private let request: EditorRequest

    @Environment(HabitStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var plan: HabitPlan
    @FocusState private var isNameFocused: Bool

    init(request: EditorRequest) {
        self.request = request
        switch request {
        case .create: _plan = State(initialValue: .blank)
        case let .edit(habit): _plan = State(initialValue: habit.plan)
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Space.l) {
                    EditorNameCard(plan: $plan, isFocused: $isNameFocused)
                    EditorSection("Цвет") { TintPicker(selection: $plan.tint) }
                    EditorSection("Иконка") { SymbolPicker(selection: $plan.symbol, color: plan.tint.color) }
                    EditorSection("Ритм") {
                        GoalStepper(goal: $plan.goal)
                        WeekdayPicker(selection: $plan.schedule, color: plan.tint.color)
                    }
                }
                .padding(Space.l)
                .frame(maxWidth: Metrics.readableWidth)
                .frame(maxWidth: .infinity)
            }
            .scrollDismissesKeyboard(.interactively)
            .background(Palette.canvas)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Закрыть", systemImage: "xmark", role: .close) { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Сохранить", systemImage: "checkmark", role: .confirm, action: save)
                        .disabled(!plan.isValid)
                }
            }
        }
        .onAppear {
            if case .create = request {
                isNameFocused = true
            }
        }
    }

    private var title: LocalizedStringKey {
        switch request {
        case .create: "Новая привычка"
        case .edit: "Привычка"
        }
    }

    private func save() {
        plan.name = plan.name.trimmingCharacters(in: .whitespacesAndNewlines)
        withAnimation(Motion.pour) {
            switch request {
            case .create: store.create(plan)
            case let .edit(habit): store.update(habit.id, plan: plan)
            }
        }
        dismiss()
    }
}

#Preview {
    HabitEditorView(request: .create)
        .environment(HabitStore.demo())
}
