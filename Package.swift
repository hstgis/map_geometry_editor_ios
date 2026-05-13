// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "MapGeometryEditorNative",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "MapGeometryEditorNative",
            targets: ["libmge"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "libmge",
            url:
                "https://github.com/hstgis/map_geometry_editor_ios/releases/download/1.0.0/libmge-ios-1.0.0.xcframework.zip",
            checksum: "174aa72797b1b367fc8b88e78d4bbcfa20456f9195e3af15e50d7beefb795cf2"
        )
    ]
)
