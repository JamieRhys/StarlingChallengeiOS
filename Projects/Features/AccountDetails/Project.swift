import ProjectDescription

let project = Project(
    name: "AccountDetails",
    targets: [
        .target(
            name: "AccountDetails",
            destinations: .iOS,
            product: .framework,
            bundleId: "uk.co.jaffakree.AniView.AccountDetails",
            infoPlist: .default,
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [
//                .external(name: "RxSwift"),
//                .external(name: "RxCocoa"),
//                .external(name: "SnapKit"),
            ],
        ),
        .target(
            name: "AccountDetailsTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "uk.co.jaffakree.AniView.AccountDetailsTests",
            infoPlist: .default,
            sources: ["Tests/**"],
            dependencies: [
                .target(name: "AccountDetails"),
//                .external(name: "Cuckoo"),
//                .external(name: "RxTest"),
//                .external(name: "RxBlocking"),
                ProjectDescription.TargetDependency.xctest
            ],
        ),
    ]
)

