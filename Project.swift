//
//  Project.swift
//  Ritual
//
//  Created by Almaz on 23.12.2026.
//  Copyright © 2026 Almaz. All rights reserved.
//

import ProjectDescription

let bundleId = "dev.almaz.ritual"
let deploymentTargets: DeploymentTargets = .iOS("27.0")

/// SwiftUI-модули по умолчанию изолированы на MainActor, RitualCore — нет.
let mainActorByDefault: Settings = .settings(base: ["SWIFT_DEFAULT_ACTOR_ISOLATION": "MainActor"])

let app: Target = .target(
    name: "Ritual",
    destinations: [.iPhone],
    product: .app,
    bundleId: bundleId,
    deploymentTargets: deploymentTargets,
    infoPlist: .extendingDefault(with: [
        "CFBundleDisplayName": "Ritual",
        "CFBundleShortVersionString": "$(MARKETING_VERSION)",
        "CFBundleVersion": "$(CURRENT_PROJECT_VERSION)",
        "ITSAppUsesNonExemptEncryption": false,
        "UILaunchScreen": [:],
        "UISupportedInterfaceOrientations": ["UIInterfaceOrientationPortrait"]
    ]),
    buildableFolders: ["App/Sources", "App/Resources"],
    dependencies: [.target(name: "RitualCore"), .target(name: "RitualUI")],
    settings: mainActorByDefault
)

let core: Target = .target(
    name: "RitualCore",
    destinations: [.iPhone],
    product: .staticFramework,
    bundleId: "\(bundleId).core",
    deploymentTargets: deploymentTargets,
    buildableFolders: ["Modules/RitualCore/Sources"]
)

let coreTests: Target = .target(
    name: "RitualCoreTests",
    destinations: [.iPhone],
    product: .unitTests,
    bundleId: "\(bundleId).core.tests",
    deploymentTargets: deploymentTargets,
    buildableFolders: ["Modules/RitualCore/Tests"],
    dependencies: [.target(name: "RitualCore")]
)

/// Динамический: Metal-библиотека шейдеров лежит в бандле самого модуля.
let ui: Target = .target(
    name: "RitualUI",
    destinations: [.iPhone],
    product: .framework,
    bundleId: "\(bundleId).ui",
    deploymentTargets: deploymentTargets,
    buildableFolders: ["Modules/RitualUI/Sources"],
    settings: mainActorByDefault
)

func scheme(_ name: String, launchArguments: [LaunchArgument] = []) -> Scheme {
    .scheme(
        name: name,
        buildAction: .buildAction(targets: ["Ritual"]),
        testAction: .targets(["RitualCoreTests"]),
        runAction: .runAction(
            executable: "Ritual",
            arguments: .arguments(launchArguments: launchArguments)
        )
    )
}

let project = Project(
    name: "Ritual",
    options: .options(
        automaticSchemesOptions: .disabled,
        defaultKnownRegions: ["ru", "Base"],
        developmentRegion: "ru"
    ),
    settings: .settings(base: [
        "SWIFT_VERSION": "6.0",
        "SWIFT_APPROACHABLE_CONCURRENCY": "YES",
        "SWIFT_EMIT_LOC_STRINGS": "YES",
        "LOCALIZATION_PREFERS_STRING_CATALOGS": "YES",
        "CODE_SIGN_STYLE": "Automatic",
        "DEVELOPMENT_TEAM": "Y9QHBXLG7J",
        "MARKETING_VERSION": "1.0",
        "CURRENT_PROJECT_VERSION": "1"
    ]),
    targets: [app, core, coreTests, ui],
    schemes: [
        scheme("Ritual"),
        scheme("Ritual Demo", launchArguments: [.launchArgument(name: "-demo", isEnabled: true)])
    ],
    fileHeaderTemplate: .string("""

    //  ___FILENAME___
    //  ___TARGETNAME___
    //
    //  Created by ___FULLUSERNAME___ on ___DATE___.
    //  Copyright © ___YEAR___ Almaz. All rights reserved.
    //
    """)
)
