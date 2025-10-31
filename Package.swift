// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MoodTracker",
    platforms: [.iOS(.v18)],
    products: [
        .library(name: "MoodTracker", targets: ["MoodTracker"]),
    ],
    targets: [
        .target(name: "MoodTracker"),
    ]
)
