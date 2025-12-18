import ProjectDescription

let project = Project(
    name: "Login",
    targets: [
        .target(
            name: "Login",
            destinations: .iOS,
            product: .framework,
            bundleId: "uk.co.jaffakree.AniView.Login",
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
            name: "LoginTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "uk.co.jaffakree.AniView.LoginTests",
            infoPlist: .default,
            sources: ["Tests/**"],
            dependencies: [
                .target(name: "Login"),
//                .external(name: "Cuckoo"),
//                .external(name: "RxTest"),
//                .external(name: "RxBlocking"),
                ProjectDescription.TargetDependency.xctest
            ],
        ),
    ]
)


