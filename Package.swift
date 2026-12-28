// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Tactile",
    platforms: [.macOS(.v14)],
    targets: [
        .target(name: "CMultitouch", path: "Sources/CMultitouch"),
        .target(name: "CSound", path: "Sources/CSound"), // the mixer's audio thread
        .target(name: "TactileKit", path: "Sources/TactileKit"),
        // The Mac widgets: an app extension, so it starts in NSExtensionMain. build.sh wraps it in an .appex.
        .executableTarget(
            name: "TactileWidgets",
            dependencies: ["TactileKit"],
            path: "Sources/TactileWidgets",
            swiftSettings: [.unsafeFlags(["-application-extension"])],
            linkerSettings: [.linkedFramework("WidgetKit"), .unsafeFlags(["-Xlinker", "-e", "-Xlinker", "_NSExtensionMain", "-Xlinker", "-application_extension"])]
        ),
        .executableTarget(
            name: "Tactile",
            dependencies: ["CMultitouch", "CSound", "TactileKit"],
            path: "Sources/Tactile",
            linkerSettings: [
                .linkedFramework("AppKit"),
                .linkedFramework("WidgetKit"),
                .linkedFramework("QuickLookThumbnailing"),
                .linkedFramework("CoreAudio"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("ServiceManagement"),
                .linkedFramework("IOKit"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("EventKit"),
                .linkedFramework("Vision"),
                .linkedFramework("CoreWLAN"),
                .linkedFramework("IOBluetooth"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("LocalAuthentication"),
                .linkedFramework("Accelerate"),
                .linkedFramework("CoreImage"),
            ]
        ),
    ]
)
