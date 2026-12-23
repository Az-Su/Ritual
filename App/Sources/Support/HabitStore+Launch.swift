//
//  HabitStore+Launch.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import Foundation
import RitualCore
import SwiftData

extension HabitStore {
    static func launch() throws -> HabitStore {
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("-demo") {
            return .demo()
        }
        #endif
        return try HabitStore(container: .ritual())
    }
}
