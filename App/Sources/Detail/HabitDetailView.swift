//
//  HabitDetailView.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct HabitDetailView: View {
    let id: Habit.ID
    let today: Day

    @Environment(HabitStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var editor: EditorRequest?
    @State private var isConfirmingDelete = false
    @State private var isDeleted = false

    var body: some View {
        if let habit = store[id] {
            let stats = HabitStats(habit: habit, today: today)
            let color = habit.plan.tint.color

            ScrollView {
                VStack(alignment: .leading, spacing: Space.xxl) {
                    HabitHero(plan: habit.plan, streak: stats.currentStreak)
                    StatsRow(stats: stats)
                    HistoryCard(habit: habit, today: today)
                }
                .padding(.horizontal, Space.l)
                .padding(.vertical, Space.s)
                .frame(maxWidth: Metrics.readableWidth)
                .frame(maxWidth: .infinity)
            }
            .background(alignment: .top) {
                Aurora(colors: [color, color.mix(with: .white, by: 0.35), Palette.canvas], strength: 1)
                    .frame(height: 380)
                    .ignoresSafeArea()
            }
            .background(Palette.canvas)
            .safeAreaBar(edge: .bottom) {
                CheckInBar(habit: habit, day: today)
            }
            .navigationTitle(habit.plan.name)
            .toolbar(removing: .title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Изменить", systemImage: "slider.horizontal.3") { editor = .edit(habit) }
                }
                ToolbarOverflowMenu {
                    Button("Удалить", systemImage: "trash", role: .destructive) { isConfirmingDelete = true }
                }
            }
            .sheet(item: $editor, content: HabitEditorView.init)
            .deleteConfirmation(for: habit, isPresented: $isConfirmingDelete) {
                isDeleted = true
                dismiss()
            }
            .onDisappear {
                // Удаляем после закрытия: карточка исчезает из списка на глазах, а не под экраном.
                guard isDeleted else { return }
                withAnimation(Motion.select) { store.delete(id) }
            }
        }
    }
}

#Preview {
    @Previewable @State var store = HabitStore.demo()

    NavigationStack {
        if let habit = store.habits.first {
            HabitDetailView(id: habit.id, today: .today)
        }
    }
    .environment(store)
}
