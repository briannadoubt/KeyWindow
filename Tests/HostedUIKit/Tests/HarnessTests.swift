#if os(iOS)
import UIKit
import SwiftUI
import XCTest
import KeyWindow

final class KeyWindowUIKitTests: XCTestCase {
    @MainActor
    func testKeyWindowFrameUsesWindowRatherThanScreen() throws {
        let scene = try XCTUnwrap(UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }.first { $0.activationState == .foregroundActive })
        let previous = scene.windows.first(where: \.isKeyWindow)
        let window = UIWindow(windowScene: scene)
        window.frame = CGRect(x: 10, y: 20, width: 230, height: 300)
        window.rootViewController = UIViewController()
        window.makeKeyAndVisible()
        defer {
            window.isHidden = true
            previous?.makeKey()
        }
        XCTAssertTrue(UIView.keyWindow() === window)
        XCTAssertEqual(EmptyView().keyWindowFrame, window.frame)
        XCTAssertEqual(EmptyView().keyWindowSafeAreaFrame, window.frame.inset(by: window.safeAreaInsets))
    }
}
#endif
