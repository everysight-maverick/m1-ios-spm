// swift-tools-version:5.5
import PackageDescription

let releaseName = "v2.6.2"
let checksumEvsKit = "16d9e44a5c3cfa84397ca232c466af0b4b7ace7527d494970f22394303db76ea"
let checksumNativeEvsKit = "548d69d7f90b28df339afaad265e9c626154200c2f6d78b85e36b779f5e44559"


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
