import ProjectDescription

public enum CuckooScript {
    public static func run(
        moduleName: String,
    ) -> TargetScript {
        .pre(
            path: .relativeToRoot("Scripts/generate_mocks.sh"),
            arguments: [
                moduleName,
            ],
            name: "Generate Cuckoo Mocks",
            basedOnDependencyAnalysis: false,
        )
    }
}
