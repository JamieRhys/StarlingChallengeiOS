import ProjectDescription

public enum CuckooScript {
    public static func run(
        moduleName: String,
        configPath: String? = nil,
    ) -> TargetScript {
        .pre(
            path: .relativeToRoot("Scripts/generate_mocks.sh"),
            arguments: [
                moduleName,
                configPath ?? "",
            ],
            name: "Generate Cuckoo Mocks",
            basedOnDependencyAnalysis: false,
        )
    }
}
