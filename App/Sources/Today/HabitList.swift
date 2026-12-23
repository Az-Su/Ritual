//
//  HabitList.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct HabitList: View {
    let day: Day
    let zoom: Namespace.ID
    @Binding var editor: EditorRequest?

    @Environment(HabitStore.self) private var store

    var body: some View {
        let habits = store.habits.filter { $0.isDue(on: day) }

        if habits.isEmpty {
            ContentUnavailableView(
                "Ничего не запланировано",
                systemImage: "moon.stars.fill",
                description: Text("В этот день можно просто отдохнуть.")
            )
            .transition(.blurReplace)
        } else {
            VStack(spacing: Space.m) {
                ForEach(habits) { habit in
                    HabitCard(habit: habit, day: day, editor: $editor)
                        .matchedTransitionSource(id: habit.id, in: zoom) { source in
                            source.clipShape(.rect(cornerRadius: Metrics.cardRadius))
                        }
                        .transition(.blurReplace)
                }
            }
            .transition(.blurReplace)
        }
    }
}
