//
//  DeleteConfirmation.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import SwiftUI

extension View {
    func deleteConfirmation(
        for habit: Habit,
        isPresented: Binding<Bool>,
        delete: @escaping () -> Void
    ) -> some View {
        confirmationDialog(
            "Удалить «\(habit.plan.name)»?",
            isPresented: isPresented,
            titleVisibility: .visible
        ) {
            Button("Удалить", role: .destructive, action: delete)
        } message: {
            Text("Вся история отметок исчезнет. Вернуть её не получится.")
        }
    }
}
