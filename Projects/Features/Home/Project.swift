import ProjectDescription

let project = Project(
    name: "Home",
    targets: [
        .target(
            name: "Home",
            destinations: .iOS,
            product: .framework,
            bundleId: "uk.co.jaffakree.AniView.Home",
            infoPlist: .default,
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [
                .project(target: "Core", path: "../../Core"),
                .external(name: "Realm"),
                .external(name: "RxSwift"),
                .external(name: "RxCocoa"),
                .external(name: "SnapKit"),
            ],
        ),
        .target(
            name: "HomeTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "uk.co.jaffakree.AniView.HomeTests",
            infoPlist: .default,
            sources: ["Tests/**"],
            dependencies: [
                .target(name: "Home"),
                .project(target: "Core", path: "../../Core"),
                .external(name: "Cuckoo"),
                .external(name: "RxTest"),
                .external(name: "RxBlocking"),
                ProjectDescription.TargetDependency.xctest
            ],
        ),
    ]
)

