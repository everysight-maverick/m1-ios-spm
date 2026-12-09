// swift-tools-version:5.5
import PackageDescription

let releaseName = "v2.6.3"
let checksumEvsKit = "aada0ce1b62a81ae85f4040da776cddb6d1abe4fa9af80bd7f4d4161d82c73c4"
let checksumNativeEvsKit = "fa872c02b839eedcf48a8bf159c04427cf320c2425b0839e994cf9952359b97a"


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
