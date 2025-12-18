
import ProjectDescription

let project = Project(
    name: "DesignSystem",
    targets: [
        .target(
            name: "DesignSystem",
            destinations: .iOS,
            product: .framework,
            bundleId: "uk.co.jaffakree.StarlingChallengeiOS.DesignSystem",
            infoPlist: .default,
            sources: ["Sources/**"]
        ),
        .target(
            name: "DesignSystemTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "uk.co.jaffakree.StarlingChallengeiOS.DesignsystemTests",
            infoPlist: .default,
            sources: ["Tests/**"],
            dependencies: [
                ProjectDescription.TargetDependency.xctest,
            ],
        )
    ],
)
