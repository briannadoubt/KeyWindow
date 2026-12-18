#if os(macOS)
import AppKit
import XCTest
@testable import KeyWindow

final class KeyWindowTests: XCTestCase {
    func testAppKitInsetsApplyOnceToEachEdge() {
        let frame = CGRect(x: 100, y: 200, width: 640, height: 480)
        let insets = NSEdgeInsets(top: 25, left: 10, bottom: 15, right: 30)
        let safe = insetAppKitWindowFrame(frame, by: insets)

        XCTAssertEqual(safe.minX, 110)
        XCTAssertEqual(safe.maxX, 710)
        XCTAssertEqual(safe.minY, 215)
        XCTAssertEqual(safe.maxY, 655)
    }

    func testZeroInsetsPreserveAppKitFrame() {
        let frame = CGRect(x: -100, y: 200, width: 640, height: 480)
        XCTAssertEqual(insetAppKitWindowFrame(frame, by: NSEdgeInsets()), frame)
    }
}
#endif
