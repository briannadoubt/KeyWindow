This optional app-hosted regression test uses a real active UIWindowScene.
The Swift Package Manager iOS test runner has no active scene.
With XcodeGen installed, run:

    cd Tests/HostedUIKit
    xcodegen generate
    xcodebuild -project KeyWindowHarness.xcodeproj -scheme Harness -destination 'platform=iOS Simulator,name=iPad Pro 11-inch (M5)' -parallel-testing-enabled NO CODE_SIGNING_ALLOWED=NO test

Choose an available iOS simulator if that device is not installed.
