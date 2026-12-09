// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "sherpa-onnx-spm",
    platforms: [
        .iOS(.v15),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "sherpa-onnx-spm",
            targets: ["sherpa-onnx-spm"]
        ),
    ],
    targets: [
        .target(
            name: "sherpa-onnx-spm",
            dependencies: ["onnxruntime", "sherpa_onnx"],
            path: "Sources/sherpa-onnx-spm"
        ),
        .binaryTarget(
            name: "onnxruntime",
            url: "https://github.com/fdddf/sherpa-onnx-spm/releases/download/1.13.8/onnxruntime.xcframework.zip",
            checksum: "dc2ceefa314357543b7a6a309432947600ead338acf6f879ec7da168ede0a7e7"
        ),
        .binaryTarget(
            name: "sherpa_onnx",
            url: "https://github.com/fdddf/sherpa-onnx-spm/releases/download/1.13.8/sherpa-onnx.xcframework.zip",
            checksum: "d78ecf761ec7c0c0260eeaeb270746812944a9bb04ac89db89eeada9ddcec496"
        ),
    ]
)
