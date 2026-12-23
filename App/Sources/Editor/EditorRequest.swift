//
//  EditorRequest.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import RitualCore

enum EditorRequest: Identifiable {
    case create
    case edit(Habit)

    var id: String {
        switch self {
        case .create: "create"
        case let .edit(habit): habit.id.uuidString
        }
    }
}
