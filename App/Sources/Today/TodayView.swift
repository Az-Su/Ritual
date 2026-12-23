//
//  TodayView.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import RitualUI
import SwiftUI

struct TodayView: View {
    @Environment(HabitStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase
    @Namespace private var zoom

    @State private var today = Day.today
    @State private var selection = Day.today
    @State private var path: [Route] = []
    @State private var editor: EditorRequest?

    var body: some View {
        let progress = DayProgress(day: selection, habits: store.habits)

        NavigationStack(path: $path) {
            ScrollView {
                if store.habits.isEmpty {
                    WelcomeView()
                        .transition(.blurReplace)
                } else {
                    VStack(spacing: Space.xl) {
                        TodayHeader(day: selection, today: today, progress: progress)
                            .padding(.horizontal, Space.l)
                        WeekStrip(selection: $selection, today: today)
                        HabitList(day: selection, zoom: zoom, editor: $editor)
                            .padding(.horizontal, Space.l)
                    }
                    .frame(maxWidth: Metrics.readableWidth)
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, Space.xl)
                    .transition(.blurReplace)
                }
            }
            .background(alignment: .top) {
                Aurora(colors: progress.tints.map(\.color), strength: 0.45 + 0.55 * progress.fraction)
                    .frame(height: 440)
                    .ignoresSafeArea()
            }
            .background(Palette.canvas)
            .navigationTitle("Привычки")
            .toolbar(removing: .title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("К сегодня", systemImage: "arrow.uturn.backward", action: returnToToday)
                }
                .hidden(selection == today)
                ToolbarItem(placement: .primaryAction) {
                    Button("Новая привычка", systemImage: "plus") { editor = .create }
                }
                .matchedTransitionSource(id: EditorRequest.create.id, in: zoom)
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case let .habit(id):
                    HabitDetailView(id: id, today: today)
                        .navigationTransition(.zoom(sourceID: id, in: zoom))
                }
            }
        }
        .tint(.primary)
        .sheet(item: $editor) { request in
            HabitEditorView(request: request)
                .navigationTransition(.zoom(sourceID: request.id, in: zoom))
        }
        .sensoryFeedback(.selection, trigger: selection)
        .onChange(of: scenePhase) { refreshToday() }
        .task {
            for await _ in NotificationCenter.default.notifications(named: .NSCalendarDayChanged).map({ _ in }) {
                refreshToday()
            }
        }
    }

    private func returnToToday() {
        withAnimation(Motion.select) { selection = today }
    }

    private func refreshToday() {
        let now = Day.today
        guard now != today else { return }
        if selection == today {
            selection = now
        }
        today = now
    }
}

#Preview {
    TodayView()
        .environment(HabitStore.demo())
}
