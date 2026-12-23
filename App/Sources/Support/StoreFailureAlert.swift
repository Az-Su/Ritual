//
//  StoreFailureAlert.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore
import SwiftUI

private struct StoreFailureAlert: ViewModifier {
    @Bindable var store: HabitStore

    func body(content: Content) -> some View {
        content.alert("Не удалось сохранить", item: $store.failure) { _ in
        } message: { failure in
            Text(failure.reason)
        }
    }
}

extension View {
    func storeFailureAlert(_ store: HabitStore) -> some View {
        modifier(StoreFailureAlert(store: store))
    }
}
