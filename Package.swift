// swift-tools-version:5.5
import PackageDescription

let releaseName = "v2.6.2-beta.2"
let checksumEvsKit = "eb88eda0c67996cff69d542af6c74f94b90002bd354038914c2507eb7629bad8"
let checksumNativeEvsKit = "3d330649e2fe05f14063363a560e0fd52f1a3b7b9efdd96767c4b08ed658d5b2"


let package = Package(
   name: "EvsKit",
   platforms: [
     .iOS(.v15),
   ],
   products: [
      .library(name: "EvsKit", targets: ["EvsKit"]),
      .library(name: "NativeEvsKit", targets: ["NativeEvsKit"])
   ],
   targets: [
      .binaryTarget(
         name: "EvsKit",
         url: "https://github.com/everysight-maverick/m1-ios-spm/releases/download/\(releaseName)/EvsKit.xcframework.zip",
         checksum:"\(checksumEvsKit)"),
      .binaryTarget(
         name: "NativeEvsKit",
         url: "https://github.com/everysight-maverick/m1-ios-spm/releases/download/\(releaseName)/NativeEvsKit.xcframework.zip",
         checksum:"\(checksumNativeEvsKit)")
   ]
)
