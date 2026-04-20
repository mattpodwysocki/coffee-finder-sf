// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CoffeeFinder",
    platforms: [.iOS(.v16)],
    dependencies: [
        .package(
            url: "https://github.com/mapbox/mapbox-maps-ios.git",
            from: "11.0.0"
        )
    ],
    targets: [
        .target(
            name: "CoffeeFinder",
            dependencies: [
                .product(name: "MapboxMaps", package: "mapbox-maps-ios")
            ],
            path: "CoffeeFinder"
        )
    ]
)
