import ProjectDescription

let project = Project(
    name: "StarlingChallengeiOS",
    targets: [
        .target(
            name: "StarlingChallengeiOS",
            destinations: .iOS,
            product: .app,
            bundleId: "uk.co.jaffakree.StarlingChallengeiOS",
            infoPlist: .extendingDefault(with: [
                "UIApplicationSceneManifest": [
                    "UIApplicationSupportsMultipleScenes": false,
                    "UISceneConfigurations": [
                        "UIWindowSceneSessionRoleApplication": [
                            [
                                "UISceneConfigurationName": "Default Configuration",
                                "UISceneDelegateClassName": "$(PRODUCT_MODULE_NAME).SceneDelegate"
                            ]
                        ]
                    ]
                ],
                "UILaunchStoryboardName": "LaunchScreen",
            ]),
            sources: [
                "StarlingChallengeiOS/Sources/**",
            ],
            resources: [
                "StarlingChallengeiOS/Resources/**",
            ],
            dependencies: [
                .project(target: "Core", path: "Projects/Core"),
//                .project(target: "DesignSystem", path: "Projects/DesignSystem"),
//                .project(target: "AccountDetails", path: "Projects/Features/AccountDetails"),
//                .project(target: "Home", path: "Projects/Features/Home"),
//                .project(target: "Login", path: "Projects/Features/Login"),
            ]
        ),
//        .target(
//            name: "StarlingChallengeiOSTests",
//            destinations: .iOS,
//            product: .unitTests,
//            bundleId: "dev.tuist.StarlingChallengeiOSTests",
//            infoPlist: .default,
//            sources: [
//                "StarlingChallengeiOS/Tests/**"
//            ],
//            dependencies: [.target(name: "StarlingChallengeiOS")]
//        ),
//        .target(
//            name: "StarlingChallengeiOSUITests",
//            destinations: .iOS,
//            product: .uiTests,
//            bundleId: "uk.co.jaffakree.StarlingChallengeiOSUITests",
//            infoPlist: .default,
//            sources: [
//                "StarlingChallengeiOS/UITests/**"
//            ],
//            dependencies: [
//                .target(name: "StarlingChallengeiOS")
//            ]
//        )
    ]
)
