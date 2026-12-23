//
//  RitualSchema.swift
//  RitualCore
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import SwiftData

enum RitualSchemaV1: VersionedSchema {
    static let versionIdentifier = Schema.Version(1, 0, 0)
    static let models: [any PersistentModel.Type] = [HabitRecord.self, CheckInRecord.self]
}

enum RitualMigrationPlan: SchemaMigrationPlan {
    static let schemas: [any VersionedSchema.Type] = [RitualSchemaV1.self]
    static let stages: [MigrationStage] = []
}

public extension ModelContainer {
    static func ritual(inMemory: Bool = false) throws -> ModelContainer {
        try ModelContainer(
            for: Schema(versionedSchema: RitualSchemaV1.self),
            migrationPlan: RitualMigrationPlan.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: inMemory)
        )
    }
}
