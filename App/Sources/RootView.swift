//
//  RootView.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import SwiftUI

/// Открывает хранилище. Если не вышло (например, кончилось место), показывает причину и повтор вместо падения.
struct RootView: View {
    @State private var store = Result { try HabitStore.launch() }

    var body: some View {
        switch store {
        case let .success(store):
            TodayView()
                .environment(store)
                .storeFailureAlert(store)
        case let .failure(error):
            ContentUnavailableView {
                Label("Не удалось открыть привычки", systemImage: "externaldrive.badge.exclamationmark")
            } description: {
                Text(error.localizedDescription)
            } actions: {
                Button("Повторить", action: reopen)
                    .buttonStyle(.glassProminent)
            }
        }
    }

    private func reopen() {
        store = Result { try HabitStore.launch() }
    }
}
