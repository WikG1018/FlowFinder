// swift-tools-version: 5.9
import PackageDescription
let package = Package(name: "Maintenance", platforms: [.macOS(.v14)], targets: [
    .target(name: "FlowFinder"),
    .testTarget(name: "RegressionTests", dependencies: ["FlowFinder"])
])
