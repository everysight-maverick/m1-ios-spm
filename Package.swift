// swift-tools-version:5.5
import PackageDescription

let releaseName = "v2.6.2-beta.1"
let checksumEvsKit = "ca901308c4776c0a54476318986090a250af6ca8ea3bd77fc39a1cdebde4c110"
let checksumNativeEvsKit = "ac6325e92abe27e418c0d25c5aa6b7eab804e4ab40631a580a9e3d9ce7991112"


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
