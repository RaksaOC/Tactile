// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Tactile",
    platforms: [.macOS(.v14)],
    targets: [
        .target(name: "CMultitouch", path: "Sources/CMultitouch"),
        .executableTarget(
            name: "Tactile",
            dependencies: ["CMultitouch"],
            path: "Sources/Tactile",
            linkerSettings: [
                .linkedFramework("AppKit"),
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
