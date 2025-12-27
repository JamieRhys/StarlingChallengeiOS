import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "Core",
    targets: [
        .target(
            name: "Core",
            destinations: .iOS,
            product: .framework,
            bundleId: "uk.co.jaffakree.StarlingChallengeiOS.Core",
            infoPlist: .default,
            sources: ["Sources/**"],
            scripts: [
                CuckooScript.run(
                    moduleName: "Core"
                )
            ],
            dependencies: [
                .external(name: "Alamofire"),
                .external(name: "Cuckoo"),
                .external(name: "RealmSwift"),
                .external(name: "Realm"),
            ],
        ),
        .target(
            name: "CoreTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "uk.co.jaffakree.StarlingChallengeiOS.CoreTests",
            infoPlist: .default,
            sources: [
                "Tests/**",
            ],
            dependencies: [
                .external(name: "Cuckoo"),
                .external(name: "RealmSwift"),
                .external(name: "Realm"),
                ProjectDescription.TargetDependency.xctest,
                .target(name: "Core"),
            ],
        ),
    ],
)
