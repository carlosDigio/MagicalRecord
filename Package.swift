// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "MagicalRecord",
    platforms: [.iOS(.v15)],
    products: [.library(name: "MagicalRecord", targets: ["MagicalRecord"])],
    targets: [
        .target(
            name: "MagicalRecord",
            path: "MagicalRecord",
            exclude: ["Core/MagicalRecordShorthandMethodAliases.h"],
            publicHeadersPath: "include",
            cSettings: [
                // The sources import each other with quotes and with <MagicalRecord/...>.
                .headerSearchPath("include/MagicalRecord"),
                // Same as the CocoaPods post_install of the app: no library logging in Debug.
                .define("MR_LOGGING_DISABLED", to: "1", .when(configuration: .debug))
            ],
            linkerSettings: [.linkedFramework("CoreData")]
        ),
        .testTarget(name: "MagicalRecordPackageTests", dependencies: ["MagicalRecord"], path: "Tests/SPM")
    ]
)
