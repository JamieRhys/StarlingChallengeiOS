import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "Modules",
    targets: [
        .target(
            name: "Home",
            destinations: .iOS,
            product: .framework,
            bundleId: "uk.co.jaffakree.StarlingChallengeiOS.Modules.Home",
            infoPlist: .default,
            sources: ["Home/Sources/**"],
            scripts: [
                CuckooScript.run(
                    moduleName: "Home",
                    configPath: "/Home"
                )
            ],
            dependencies: [
                .project(target: "Core", path: "../Core"),
                .external(name: "Realm"),
                .external(name: "RxCocoa"),
                .external(name: "RxSwift"),
                .external(name: "SnapKit"),
            ]
        ),
        .target(
            name: "HomeTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "uk.co.jaffakree.StarlingChallengeiOS.HomeTests",
            infoPlist: .default,
            sources: [
                "Home/Test/**",
                "../Core/Test/CoreMocks.swift"
            ],
            dependencies: [
                .target(name: "Home"),
                .project(target: "Core", path: "../Core"),
                .external(name: "Cuckoo"),
                .external(name: "Realm"),
                .external(name: "RealmSwift"),
                .external(name: "RxBlocking"),
                .external(name: "RxTest"),
                .xctest,
            ]
        ),
    ]
)
