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
                    moduleName: "Core",
//                    sources: "${SRCROOT}/Projects/Core/Sources",
//                    output: "${SRCROOT}/Projects/Core/Tests/GeneratedMocks"
                )
            ],
            dependencies: [
                .external(name: "Cuckoo"),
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
                ProjectDescription.TargetDependency.xctest,
            ],
        ),
    ],
)
